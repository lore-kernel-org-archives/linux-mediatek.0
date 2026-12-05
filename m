Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 242CA606A322
	for <linux-mediatek@archiver.kernel.org>; Sat,  5 Dec 2026 11:05:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eRAL06yd;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fJ2a4dAY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=jdrwas5VYpocJncKxlFL0ioqZ0bNuLYxcBN4GHCvlGs=; b=eRAL06ydtk1x77xq4RZHFahSBu
	x7bFHJLFaVtvsT4waxkpLCQ02ANtOah3fx2RB9FKnCv5KyM+AEIpQTHIgJHnuBXFWD1NuC6YKWm+L
	oUUMi2SydM/Bf7StWhFfe0Qhp7ANLwhRPjdTnZGE7V90j8S1e6ajJQM/o6Z4uXGZYs3HClbsYRaVU
	auBPv2YNQEqnbhzMvnf8qR+6RYp+e4yYpDD3/8tPAwoYTPZASfEcuB/2wALsesI3WrLbLl/brDwwg
	4jPtBzoYcWPaadTWZU4SlW9dQ4lij84uRUqfHAutZ7cXZNa4360yizsGI80uW+d2eV9InkXcFmARI
	NvB+dvSQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZnZt-00000002LFp-1onY;
	Sat, 05 Dec 2026 11:05:17 +0000
Received: from m16.mail.163.com ([220.197.31.2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZnZo-00000002LFP-3qDo
	for linux-mediatek@lists.infradead.org;
	Sat, 05 Dec 2026 11:05:15 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=jd
	rwas5VYpocJncKxlFL0ioqZ0bNuLYxcBN4GHCvlGs=; b=fJ2a4dAYPPS0idwtUo
	zr94wn0HFcse9L8NsAkqhgjqq5cDpfwgsAJQV1kPuZSQUMttI0on7PmazDSlEjOd
	ix3Asv0joK5fzdiAk/rSzgp8M5Ya8qZ4fLKpnWodM/hHoJOuxVD/vgkMwn5N1qcd
	SLj9NsF6UIsLBkIHQ+tDsu4OA=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD33yrQ7xNrZ0IIMw--.42295S2;
	Sat, 05 Dec 2026 19:04:49 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-media@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	stable@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH] media: platform: mtk-mdp3: reject zero-sized crop/compose in scaling check
Date: Sat,  5 Dec 2026 19:04:48 +0800
Message-ID: <20261205110448.74-1-shxzhaosr@163.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD33yrQ7xNrZ0IIMw--.42295S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7AFyUurW3ZFWfuF1DCr4xtFb_yoW8Wr1UpF
	40vay7ArWUGr40vw17tw18AFWrAr1Fqw4UWas29w48AFy5GF42krWjya4qvrZ7JFy5tay3
	Xryqvr9xCaySyaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0p_fOzUUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7hHPDmsT79H5EQAA3Q
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_030513_405836_AE35A1E8 
X-CRM114-Status: UNSURE (   8.66  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mdp_check_scaling_ratio() divides the crop and compose sizes:

	if ((crop_w / comp_w) > limit->h_scale_down_max ||
	    ...
	    (comp_w / crop_w) > limit->h_scale_up_max || ...)

crop and compose come from the userspace selections stored through
VIDIOC_S_SELECTION.  mdp_try_crop() only clamps the rectangle ends into
the frame (mdp_clamp_start/end) and never enforces a minimum size, so a
S_SELECTION with width/height 0 (or flags that collapse the rect) yields a
zero width/height, and the divisions then trap when streaming starts.

Reject a zero crop or compose size.

Fixes: 61890ccaefaf ("media: platform: mtk-mdp3: add MediaTek MDP3 driver")
Cc: stable@vger.kernel.org
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
 drivers/media/platform/mediatek/mdp3/mtk-mdp3-regs.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/media/platform/mediatek/mdp3/mtk-mdp3-regs.c b/drivers/media/platform/mediatek/mdp3/mtk-mdp3-regs.c
index 644b223..5b8ba05 100644
--- a/drivers/media/platform/mediatek/mdp3/mtk-mdp3-regs.c
+++ b/drivers/media/platform/mediatek/mdp3/mtk-mdp3-regs.c
@@ -296,6 +296,10 @@ int mdp_check_scaling_ratio(const struct v4l2_rect *crop,
 		comp_h = compose->height;
 	}
 
+	/* mdp_try_crop() can produce a zero-sized rect from S_SELECTION */
+	if (!crop_w || !crop_h || !comp_w || !comp_h)
+		return -ERANGE;
+
 	if ((crop_w / comp_w) > limit->h_scale_down_max ||
 	    (crop_h / comp_h) > limit->v_scale_down_max ||
 	    (comp_w / crop_w) > limit->h_scale_up_max ||
-- 
2.53.0


