Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69F5E606A320
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 14:01:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IHNyOXNK;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=yCLUpsfk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Subject:Cc:From:To:Date:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=dlpgKXP2L7ZVfwFKpu1HPWbL3NjRsmQw3wem14E5neU=; b=IHNyOXNK4GnY3JEwvCxS6cWien
	Nvf1pRKMIREoz6H2v544ordiGOrcLCmrZ+WjAPblmcw7pHjTGZxzxzHYmWOJ6ZebmNJUf3o41NuBs
	dUHS6J1wp6wiW2xk15fHEanxcYrp5ziuf1MWRhlnzVwfXkc4yBHTeh0UWYsM9t5Fr2O6ps+JS9WKJ
	PH7pFsaTDYoMIGSC1eFOubO60JavcOWedZPLIgUWMS136VNlyyLLtjjrtRZNvWFnDThs7NWBFxnBy
	Fo3FbRLSabALdwukdhXVji23TDR12PeOwQMbJGfYnpBxmbxi5krMv0rW5qzXrsPXuATyxdCbwbt5D
	qSzyaWEA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpZB-0000000Dy0f-0F9A;
	Wed, 16 Dec 2026 14:01:13 +0000
Received: from mail-106104.protonmail.ch ([79.135.106.104])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpYz-0000000DxwQ-2KbD
	for linux-mediatek@lists.infradead.org;
	Wed, 16 Dec 2026 14:01:11 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797429648; x=1797688848;
	bh=dlpgKXP2L7ZVfwFKpu1HPWbL3NjRsmQw3wem14E5neU=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=yCLUpsfkSeEIIqdJi5nzAF8tpNew2COx+lerq0Z+mpyJqebTdwM/0XJ4FqI5i3rQ+
	 6n/CzamSme6baKBEKvmHsehynBuoF61Dpx7X+xa8jYEqO8HCHFIkgcjupBdDu/UhmU
	 Fh98yH15S2FUPmTe+Vu8QQty+xqH15gIxJ+dSLucP/6j9hNnjKAQ/jxmax+U9PnOIE
	 pOhOlH0ltAaKE/LsT+FX4vZUjPTwS309j8tBytrEV0VYiXPn66KDtU4AtF/tRPqnL6
	 EhmgU5YlbVBceoohdQX2hrjpqxuDnp/Rwt8cEgpmU9VmukMFO/p0wF183NM/vaMS8O
	 RhBpO1kKT0iew==
Date: Wed, 16 Dec 2026 14:00:42 +0000
To: Liam Girdwood <lgirdwood@gmail.com>
From: Minwoo Choi <binast.c@proton.me>
Cc: Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>, "linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>, Shunli Wang <shunli.wang@mediatek.com>
Subject: [PATCH] ASoC: mediatek: mt8183-da7219: Release headset OF node after card teardown
Message-ID: <XusWXMXu1gmxLrsESEzd8EoBjidxOuLLXcXm-wZ-yZ6-ROcacy7_zqc-jYXsljMDGzHagP_lWDaHCi7UmXjvHsf4VMsvat85G-CFiX0P9pw=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: c92841d3c04a4cb3e81008942c91e4592698030f
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_060105_186021_E30C04AD 
X-CRM114-Status: UNSURE (   8.96  )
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

The MT8183 DA7219 machine driver retains a headset codec OF node in its
static DAI link. Failure and device removal do not return the reference.

Register managed cleanup before card registration, then return the node
and clear the pointer after card teardown. A QEMU KUnit test checks the
node put on release.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Fixes: ebbddc75bbe8 ("ASoC: Mediatek: MT8183: Add machine driver with DA721=
9")

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 sound/soc/mediatek/mt8183/mt8183-da7219-max98357.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/sound/soc/mediatek/mt8183/mt8183-da7219-max98357.c b/sound/soc=
/mediatek/mt8183/mt8183-da7219-max98357.c
index fdcfd7cf8759c9a727d2243ce23838bbd32712ef..c2c224dd604d2aca13c0b0b855d=
f845ee9065081 100644
--- a/sound/soc/mediatek/mt8183/mt8183-da7219-max98357.c
+++ b/sound/soc/mediatek/mt8183/mt8183-da7219-max98357.c
@@ -732,6 +732,13 @@ static struct snd_soc_card mt8183_da7219_rt1015p_card =
=3D {
 =09.num_configs =3D ARRAY_SIZE(mt6358_codec_conf),
 };
=20
+static void mt8183_da7219_put_headset_node(void *data)
+{
+=09if (mt8183_da7219_max98357_headset_dev.dlc.of_node =3D=3D data)
+=09=09mt8183_da7219_max98357_headset_dev.dlc.of_node =3D NULL;
+=09of_node_put(data);
+}
+
 static int mt8183_da7219_max98357_dev_probe(struct platform_device *pdev)
 {
 =09struct snd_soc_card *card;
@@ -822,6 +829,12 @@ static int mt8183_da7219_max98357_dev_probe(struct pla=
tform_device *pdev)
 =09=09goto put_hdmi_codec;
 =09}
=20
+=09ret =3D devm_add_action_or_reset(&pdev->dev,
+=09=09=09=09=09mt8183_da7219_put_headset_node,
+=09=09=09=09=09mt8183_da7219_max98357_headset_dev.dlc.of_node);
+=09if (ret)
+=09=09goto put_hdmi_codec;
+
 =09priv =3D devm_kzalloc_obj(&pdev->dev, *priv);
 =09if (!priv) {
 =09=09ret =3D -ENOMEM;

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
--=20
2.54.0 (Apple Git-157)



