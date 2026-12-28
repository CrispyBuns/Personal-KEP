MtMoonPokecenter_Script:
	call Serial_TryEstablishingExternallyClockedConnection
	jp EnableAutoTextBoxDrawing

MtMoonPokecenter_TextPointers:
	dw MtMoonHealNurseText
	dw MtMoonPokecenterText2
	dw MtMoonPokecenterText3
	dw MtMoonFossilReviverText
	dw MtMoonPokecenterText5
	dw MtMoonTradeNurseText
	dw MtMoonPokecenterText6

MtMoonHealNurseText:
	script_pokecenter_nurse

MtMoonPokecenterText2:
	text_far _MtMoonPokecenterText1
	text_end

MtMoonPokecenterText3:
	text_far _MtMoonPokecenterText3
	text_end

MtMoonPokecenter_GetFossilsInBag:
; Construct a list of all fossils in the player's bag.
	xor a
	ld [wFilteredBagItemsCount], a
	ld de, wFilteredBagItems
	ld hl, MtMoonPokecenterFossilsList
.loop
	ld a, [hli]
	and a
	jr z, .done
	push hl
	push de
	ld [wd11e], a
	ld b, a
	predef GetQuantityOfItemInBag
	pop de
	pop hl
	ld a, b
	and a
	jr z, .loop
	ld a, [wd11e]
	ld [de], a
	inc de
	push hl
	ld hl, wFilteredBagItemsCount
	inc [hl]
	pop hl
	jr .loop
.done
	ld a, $ff
	ld [de], a
	ret

MtMoonPokecenterFossilsList:
	db DOME_FOSSIL
	db HELIX_FOSSIL
	db OLD_AMBER
	db WING_FOSSIL
	db 0

MtMoonFossilReviverText:
	text_asm
	CheckEvent EVENT_GAVE_FOSSIL_TO_LAB
	jr nz, .fossilAlreadyGiven
	ld hl, .IntroText
	call PrintText
	call MtMoonPokecenter_GetFossilsInBag
	ld a, [wFilteredBagItemsCount]
	and a
	jr z, .noFossils
	farcall GiveFossilToCinnabarLab
	jr .done
.noFossils
	ld hl, .NoFossilsText
	call PrintText
	jr .done
.fossilAlreadyGiven
	CheckEventAfterBranchReuseA EVENT_LAB_STILL_REVIVING_FOSSIL, EVENT_GAVE_FOSSIL_TO_LAB
	jr z, .fossilReady
	ld hl, .StillRevivingText
	call PrintText
	jr .done
.fossilReady
	call MtMoonPokecenter_LoadFossilItemAndMonName
	ld hl, .FossilReadyText
	call PrintText
	SetEvent EVENT_LAB_HANDING_OVER_FOSSIL_MON
	ld a, [wFossilMon]
	ld b, a
	ld c, 12
	call GivePokemon
	jr nc, .done
	ResetEvents EVENT_GAVE_FOSSIL_TO_LAB, EVENT_LAB_STILL_REVIVING_FOSSIL, EVENT_LAB_HANDING_OVER_FOSSIL_MON
.done
	jp TextScriptEnd

.IntroText
	text_far _MtMoonFossilReviverIntroText
	text_end

.NoFossilsText
	text_far _MtMoonFossilReviverNoFossilsText
	text_end

.StillRevivingText
	text_far _MtMoonFossilReviverStillRevivingText
	text_end

.FossilReadyText
	text_far _Lab4Text_75dd5
	text_end

MtMoonPokecenter_LoadFossilItemAndMonName:
	farjp LoadFossilItemAndMonName

MtMoonPokecenterText5:
	text_far _MtMoonPokecenterText5
	text_end

MtMoonTradeNurseText:
	script_cable_club_receptionist

MtMoonPokecenterText6:
	text_asm
	callfar PokecenterChanseyText
	jp TextScriptEnd
