Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A53B606A320
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 13:57:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hwHzux0q;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=ymgec23g4bg2xgmwho4tlhlo2a.protonmail2 header.b=Mh5nsZgW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Subject:Cc:From:To:Date:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=gC2XUOSA33fYRixKpBMQnZUcKnaqs54SCA0wv8/pas0=; b=hwHzux0q5FcHt3yqg7LJJ3LtcA
	Rcn4DvYaJ2B8hLMBFeW9n8HyO/scGko2RF+mfNbi6wp7aT5mkLfj6K2Ey2GxFznP88E+n8JqnAvSu
	2VIsWfqnqRj/Z0rUKfq382mKr4XcDErA/6A/NwgjuY6kTeq1VM+qQa3kWUrrlnXd6ODLhIElKEP7B
	roHSX+g8hO596/7XPJC7ZRGd1hbtmbBd8bZvgk1IVkO/sy7r0lQZCFnyxzhTOdjvwPteM7YD2VcsY
	Qmlj+zbxE7b/u/iQ7f0lYec+3RNugqjWJsnSoIDJaRQ9XKY/qBxLHTYDns67/4NgPcdJ0p2G1aaRN
	9V7lcILA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpVA-0000000DwOw-1Q5J;
	Wed, 16 Dec 2026 13:57:04 +0000
Received: from mail-43166.protonmail.ch ([185.70.43.166])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpV7-0000000DwO1-2DZe;
	Wed, 16 Dec 2026 13:57:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=ymgec23g4bg2xgmwho4tlhlo2a.protonmail2; t=1797429417;
	x=1797688617; bh=gC2XUOSA33fYRixKpBMQnZUcKnaqs54SCA0wv8/pas0=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=Mh5nsZgWfrSjgsby+24+sVdhKaWqT+NvSjEStRwqIvunPr2tcEfMAbHECQBXinv9b
	 wY5M1d5NTMRaJsnbgrVVlm0XSNbc5674jeFxHdrpv2uGa3hOozLWnPUcwAtM1iUi+5
	 AtAE3nPGvgow3MjeRb28X+PRgTVW4oWMfbUQ5Le2oWMw4jZh+X4gWCvJpWWU1fa3/N
	 9XCSkf0PQFyQwxcoCT92R9K6MbmeUTYgL9BayVcICJgRP+n1lSnsA7lre1q2pWOgHF
	 OgUH7GYHOP1jF3jxoRVrRJVpuk1s7EN9xbeKN0dPZJDHf0H81eJ+7ph9uP8BS89Kd5
	 YHxMcH3+X2AxQ==
Date: Wed, 16 Dec 2026 13:56:53 +0000
To: Liam Girdwood <lgirdwood@gmail.com>
From: Minwoo Choi <binast.c@proton.me>
Cc: Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>, "linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>, Alexandre Mergnat <amergnat@baylibre.com>
Subject: [PATCH] ASoC: mediatek: Release common platform and ADSP OF nodes
Message-ID: <6IYM7tHvcoynijdbdpzQKGMK1Amcj3yBpyl6ngr-s5ZL0xc9XUL5xBCajAaXW53wkpQwa5lLxPBvwIlvWoGxdTSrkSGhqD-KKIPxStzEiPg=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: b3b85726d6241f2f513ca36bacbf56f19a45c167
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_055701_714519_B287848A 
X-CRM114-Status: UNSURE (   7.61  )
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

The machine driver retains the common platform and ADSP OF node references
in DAI links. Neither card registration failure nor device removal returns
the references.

Register managed node cleanup before card registration, so the references
remain valid through card teardown and are returned afterward. A QEMU
KUnit test checks both node puts on release.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Fixes: bce93a162505 ("ASoC: mediatek: Add common machine soundcard driver p=
robe mechanism")

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 .../mediatek/common/mtk-soundcard-driver.c    | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/sound/soc/mediatek/common/mtk-soundcard-driver.c b/sound/soc/m=
ediatek/common/mtk-soundcard-driver.c
index d0a7dd619feb37735e16d4eee2702fe5d450abe4..227eab6893c92e1bcfaae409389=
20bda973c328e 100644
--- a/sound/soc/mediatek/common/mtk-soundcard-driver.c
+++ b/sound/soc/mediatek/common/mtk-soundcard-driver.c
@@ -134,6 +134,11 @@ static void mtk_soundcard_put_card_reference(void *dat=
a)
 =09clean_card_reference(data);
 }
=20
+static void mtk_soundcard_put_node(void *data)
+{
+=09of_node_put(data);
+}
+
 int mtk_soundcard_startup(struct snd_pcm_substream *substream,
 =09=09=09  enum mtk_pcm_constraint_type ctype)
 {
@@ -351,6 +356,22 @@ int mtk_soundcard_common_probe(struct platform_device =
*pdev)
 =09}
=20
 =09if (!needs_legacy_probe) {
+=09=09/* The links keep these nodes until the card is unregistered. */
+=09=09ret =3D devm_add_action_or_reset(&pdev->dev,
+=09=09=09=09=09       mtk_soundcard_put_node,
+=09=09=09=09=09       platform_node);
+=09=09if (ret) {
+=09=09=09of_node_put(adsp_node);
+=09=09=09goto err_restore_dais;
+=09=09}
+=09=09if (adsp_node) {
+=09=09=09ret =3D devm_add_action_or_reset(&pdev->dev,
+=09=09=09=09=09=09       mtk_soundcard_put_node,
+=09=09=09=09=09=09       adsp_node);
+=09=09=09if (ret)
+=09=09=09=09goto err_restore_dais;
+=09=09}
+
 =09=09ret =3D parse_dai_link_info(card);
 =09=09if (ret)
 =09=09=09goto err_restore_dais;

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
--=20
2.54.0 (Apple Git-157)



