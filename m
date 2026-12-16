Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D9A260A2607
	for <linux-mediatek@archiver.kernel.org>; Wed, 16 Dec 2026 14:05:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L4NCGbgL;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=6vrh5pdo3vhlxbk2lypykxv5ni.protonmail2 header.b=xq41uCxa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Subject:Cc:From:To:Date:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=muFDnpWgZ91jE6+Cr9UHXP+hFQDtQcKuYdlsBxnUHqg=; b=L4NCGbgLHGzymafwHzxyC2pdCC
	2sVbIK4pQoCPxtsAMjEqCVK1wxHjW/PhRh11x8j6Urxhn4ni48r3GeOWZmsjgyHslKxeqff6yj/Hb
	4vFWKFBGPuOO0cIHP7o2BD5DXN2QjX0t4YsWuVcvkYbushfop4v2tfAItM6oIQEvsDoPsDGLw9yh2
	7HBkJs0JPgxvX8BXZN1WXr/1fErmijQNYddUOBFg20sRzuQ4E8mPW1ERNAKLKD5tEk3YdEdWmdQ13
	DzIomWRP1aEZsmyGiAs4vfdROwY+4wio6Ei7F1WI8YoxPAsIcwWoHCjFS2qGRCTNM8zOlu8DNPm/m
	8nCLYnRQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpdM-0000000DzSA-2aAM;
	Wed, 16 Dec 2026 14:05:32 +0000
Received: from mail-43166.protonmail.ch ([185.70.43.166])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdpdK-0000000DzPs-0VTb
	for linux-mediatek@lists.infradead.org;
	Wed, 16 Dec 2026 14:05:31 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=6vrh5pdo3vhlxbk2lypykxv5ni.protonmail2; t=1797429918;
	x=1797689118; bh=muFDnpWgZ91jE6+Cr9UHXP+hFQDtQcKuYdlsBxnUHqg=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=xq41uCxa+y4gcE5+ZKfDpgU6H4H5tP0R72BSi7ToC1COtAT3HBtUhpROo0NYs3elw
	 5yvXgzGPwJTkxEXbd7mQGAvIfpKGWo2wP44GMeOG8yTchhCVsTZ9U2odTsR7rfimor
	 wIJA2j9k6kUDUuAILpCOXUjZ6hbRESLFyrqurq7XF0se6qZ/CLhi6q2u+kW+eGINbe
	 8Kbflhfka+F//ETmpGO5/Gvlfhu5eisPmB8oFEESLYPpJeaYHwCqiSNqx07ZTHLsAp
	 nj3ZAsZ4iRl5CPBgNTiTRfC2dZ78Go9Y8xkIcz50yvnHzwfboW8yvHbM1ZErAb18Xr
	 TCFz+zFifSv/Q==
Date: Wed, 16 Dec 2026 14:05:13 +0000
To: Liam Girdwood <lgirdwood@gmail.com>
From: Minwoo Choi <binast.c@proton.me>
Cc: Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>, "linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>, Alexandre Mergnat <amergnat@baylibre.com>
Subject: [PATCH] ASoC: mediatek: mt8365: Balance runtime PM on component registration failure
Message-ID: <gQMQu7FsLkXoQFXPvo95YHgExy6JB79DjV26buJHC8xCDzpr7hSjvGHtSjOsmtoyJhbPmMO_ABY-pCUGNzrE4yI08i4K1ytOw1QqBDGc4ss=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: 32e940cee0a0969f30f1a2b21bf8b91c5d3684ba
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_060530_339245_7C091549 
X-CRM114-Status: UNSURE (   7.78  )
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

MT8365 AFE probe takes a runtime PM reference before registering the
component. Registration failure leaves that reference and the top clock
gate enabled.

Check the resume result and, on registration failure, close the clock gate
and put the runtime PM reference while suspending. A QEMU KUnit test
checks the usage count.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Fixes: e1991d102bc2 ("ASoC: mediatek: mt8365: Add the AFE driver support")

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 sound/soc/mediatek/mt8365/mt8365-afe-pcm.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/sound/soc/mediatek/mt8365/mt8365-afe-pcm.c b/sound/soc/mediate=
k/mt8365/mt8365-afe-pcm.c
index 7e5c9ffb83147a7b391eec60276bd563477f356a..4ae7ae149fcd231ff92f7cd199f=
4cd6540002e68 100644
--- a/sound/soc/mediatek/mt8365/mt8365-afe-pcm.c
+++ b/sound/soc/mediatek/mt8365/mt8365-afe-pcm.c
@@ -2208,7 +2208,9 @@ static int mt8365_afe_pcm_dev_probe(struct platform_d=
evice *pdev)
 =09if (ret)
 =09=09return ret;
=20
-=09pm_runtime_get_sync(&pdev->dev);
+=09ret =3D pm_runtime_resume_and_get(&pdev->dev);
+=09if (ret)
+=09=09return ret;
 =09afe->reg_back_up_list =3D mt8365_afe_backup_list;
 =09afe->reg_back_up_list_num =3D ARRAY_SIZE(mt8365_afe_backup_list);
 =09afe->runtime_resume =3D mt8365_afe_runtime_resume;
@@ -2228,6 +2230,8 @@ static int mt8365_afe_pcm_dev_probe(struct platform_d=
evice *pdev)
 =09=09=09=09=09      afe->num_dai_drivers);
 =09if (ret) {
 =09=09dev_warn(dev, "err_platform\n");
+=09=09mt8365_afe_disable_top_cg(afe, MT8365_TOP_CG_AFE);
+=09=09pm_runtime_put_sync_suspend(&pdev->dev);
 =09=09return ret;
 =09}
=20

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
--=20
2.54.0 (Apple Git-157)



