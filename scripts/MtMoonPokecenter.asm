MtMoonPokecenter_Script:
	call Serial_TryEstablishingExternallyClockedConnection
	jp EnableAutoTextBoxDrawing

MtMoonPokecenter_TextPointers:
	dw MtMoonHealNurseText
	dw MtMoonPokecenterText2
	dw MtMoonPokecenterText3
	dw MtMoonAerodactylDealerText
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

MtMoonAerodactylDealerText:
	text_asm
	CheckEvent EVENT_GOT_AERODACTYL
	jr nz, .alreadyGotAerodactyl
	ld hl, .IntroText
	call PrintText
	call YesNoChoice
	ld a, [wCurrentMenuItem]
	and a
	jr nz, .refused
	ld a, AERODACTYL
	ld b, a
	ld c, 12
	call GivePokemon
	jr nc, .partyFull
	SetEvent EVENT_GOT_AERODACTYL
	ld hl, .ReceivedText
	call PrintText
	jr .done
.refused
	ld hl, .RefusedText
	call PrintText
	jr .done
.partyFull
	ld hl, .PartyFullText
	call PrintText
	jr .done
.alreadyGotAerodactyl
	ld hl, .AlreadyGotText
	call PrintText
.done
	jp TextScriptEnd

.IntroText
	text_far _MtMoonAerodactylDealerIntroText
	text_end

.ReceivedText
	text_far _MtMoonAerodactylDealerReceivedText
	sound_get_item_1
	text_end

.RefusedText
	text_far _MtMoonAerodactylDealerRefusedText
	text_end

.PartyFullText
	text_far _MtMoonAerodactylDealerPartyFullText
	text_end

.AlreadyGotText
	text_far _MtMoonAerodactylDealerAlreadyGotText
	text_end

MtMoonPokecenterText5:
	text_far _MtMoonPokecenterText5
	text_end

MtMoonTradeNurseText:
	script_cable_club_receptionist

MtMoonPokecenterText6:
	text_asm
	callfar PokecenterChanseyText
	jp TextScriptEnd
