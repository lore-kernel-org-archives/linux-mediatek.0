Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABE4A606A322
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 13:54:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zZ00V2tR;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=apjvxxa7ezaqrdovlitdynzwfa.protonmail2 header.b=ATSSdsg8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Subject:Cc:From:To:Date:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=9LiowJYF4/tIsMpf5h3g957rxIoL0BtGrXtMnTm5X90=; b=zZ00V2tRqdYp7qcCia3DkL72ZF
	XX1QXaBbpfKHHchiDZlJu4dKgh16pk5WMR6bbLRmSCj6f9KhQOdECd65GrwgqoyvUQTbwH4ck2iTg
	hWWD8o4nV6a4SKLvt62XkfDKKYxpM2slMQXQm8N7HsoRyhx5TmC/b0ZdLImKYaaUo5QNY/aZCuImQ
	ebwbPMuSMGnruyGcKk9nrltl9f/y46gtAdB5xUuagEUzR3Dwu87vyQNBWE4aVWspRXFSpm4yWKJqB
	IkkGjFILTlkvL+TKdezOWtg4s9sdp5cOWHBB24xcpMgtSTo3U23xJJxnVYvp1ulsU+WDYHetBCmrv
	vGTmFF/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpSq-0000000DvsU-1g0G;
	Wed, 16 Dec 2026 13:54:40 +0000
Received: from mail-10699.protonmail.ch ([79.135.106.99])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpSn-0000000Dvrb-3cIH
	for linux-mediatek@lists.infradead.org;
	Wed, 16 Dec 2026 13:54:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=apjvxxa7ezaqrdovlitdynzwfa.protonmail2; t=1797429275;
	x=1797688475; bh=9LiowJYF4/tIsMpf5h3g957rxIoL0BtGrXtMnTm5X90=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=ATSSdsg8Wj2qJKj4rBokbiTePrO/WI04BO/D9nC8k5KzXtHMNj9lYXk22HoxhNWCh
	 Fs0CSen4HlP3Ak6K6fXctBBwA0OD1hw7WJjTumC3ZcMxfQv6buq1Om/MVAU/vDgpSs
	 CBa7a/TuGeLBFQOHvz5zpdeOptEjOmUJ4PSluXobJltYM8+hsU+rt/CsOWKgUFzLUP
	 6UAchy7ma5RfG8U1iJnus8e/pEYXPSglmRa6qyAueyoC1o7hpM9Z196Kk1Yc8e7qI5
	 eIpJ46AKf13dXv3g8rDGlMsaP5965XKQkk2cB1FneKLgqpst0ZalHdXKm8OuylxtjR
	 qgAfAC1029yIA==
Date: Wed, 16 Dec 2026 13:54:25 +0000
To: Liam Girdwood <lgirdwood@gmail.com>
From: Minwoo Choi <binast.c@proton.me>
Cc: Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>, "linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>
Subject: [PATCH] ASoC: mediatek: mt8195: Release legacy codec node references
Message-ID: <do51ynm5yYBKv4mcvTDlUX5I--tlxWLc2YU_y7i8VharMpCjqYl1Y6YzXWp-Xlo-vhMxnQYTL3DePkJsOTbCxDvQmPW9Mai5Gfs6nLX-0q4=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: 30f6bcf04dffbae6794f8723da7851db41934f75
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_055438_063398_9BEA346C 
X-CRM114-Status: UNSURE (   8.72  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The legacy MT8195 sound card probe obtains codec, DP, and HDMI OF nodes
but never drops their references. Keep the references while the DAI
links can be used for a deferred card bind, then release them after
the device-managed card is unregistered.

Register one device-managed cleanup action for the three nodes. This
also releases them if card registration fails.

An x86_64 QEMU KUnit test ran the legacy probe with synthetic nodes.
Each node's put count changed from zero to one at devres cleanup.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Fixes: 6718e1ed93cc ("ASoC: mediatek: mt8195: Migrate to mtk_soundcard_comm=
on_probe")

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 sound/soc/mediatek/mt8195/mt8195-mt6359.c | 26 ++++++++++++++++++++++-
 1 file changed, 25 insertions(+), 1 deletion(-)

diff --git a/sound/soc/mediatek/mt8195/mt8195-mt6359.c b/sound/soc/mediatek=
/mt8195/mt8195-mt6359.c
index 0040787df22fd98894c5e4f1ecddfd291ddcb1a1..90ed77a95b8d411ecdbf60aa765=
b2dda8e1bbc6d 100644
--- a/sound/soc/mediatek/mt8195/mt8195-mt6359.c
+++ b/sound/soc/mediatek/mt8195/mt8195-mt6359.c
@@ -1272,16 +1272,36 @@ static int mt8195_dai_link_fixup(struct snd_soc_pcm=
_runtime *rtd,
 =09return ret;
 }
=20
+struct mt8195_legacy_node_refs {
+=09struct device_node *codec;
+=09struct device_node *dp;
+=09struct device_node *hdmi;
+};
+
+static void mt8195_legacy_put_nodes(void *data)
+{
+=09struct mt8195_legacy_node_refs *refs =3D data;
+
+=09of_node_put(refs->codec);
+=09of_node_put(refs->dp);
+=09of_node_put(refs->hdmi);
+}
+
 static int mt8195_mt6359_legacy_probe(struct mtk_soc_card_data *soc_card_d=
ata)
 {
 =09struct mtk_platform_card_data *card_data =3D soc_card_data->card_data;
 =09struct snd_soc_card *card =3D card_data->card;
+=09struct mt8195_legacy_node_refs *refs;
 =09struct device_node *codec_node, *dp_node, *hdmi_node;
 =09struct snd_soc_dai_link *dai_link;
 =09struct device *dev =3D card->dev;
 =09bool is5682s, init6359 =3D false;
 =09int i;
=20
+=09refs =3D devm_kzalloc(dev, sizeof(*refs), GFP_KERNEL);
+=09if (!refs)
+=09=09return -ENOMEM;
+
 =09if (strstr(card->name, "_5682s")) {
 =09=09codec_node =3D of_find_compatible_node(NULL, NULL, "realtek,rt5682s"=
);
 =09=09is5682s =3D true;
@@ -1369,7 +1389,11 @@ static int mt8195_mt6359_legacy_probe(struct mtk_soc=
_card_data *soc_card_data)
 =09=09}
 =09}
=20
-=09return 0;
+=09refs->codec =3D codec_node;
+=09refs->dp =3D dp_node;
+=09refs->hdmi =3D hdmi_node;
+
+=09return devm_add_action_or_reset(dev, mt8195_legacy_put_nodes, refs);
 }
=20
 static int mt8195_mt6359_soc_card_probe(struct mtk_soc_card_data *soc_card=
_data, bool legacy)

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
--=20
2.54.0 (Apple Git-157)



