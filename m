Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3016606A32D
	for <linux-mediatek@archiver.kernel.org>; Sat, 19 Dec 2026 01:54:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jOT5vm0m;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PFnBwIvl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=kJkfursq7Qor2ujlhe7hJ/qAvZYFXWPHqfpQUJT88Gc=; b=jOT5vm0mMxCSoHUmWKL5BRGCIh
	kgEKo4bY0xbMpAkmb4InjUbPhbRioAdKQSS0f04tJt60yj8QH0pXxuxlEEHooe8wbF0R9Hs+wOU9/
	7es+FZV9vXIyU/Qx6HhZxlfkOZigbv3tD7D0ChfgA+uGho9/L6e75qTRPXAKDJDnRVg5rra1XIcmP
	ezR/+VqtwU7vn79A08rsp6lH4SFZXQm3QTIOwzaQsL10mJHG61+vOmCKUbmzry6L0+b1uN7DHli1w
	eNiyh+AM6SiPT7aucJwrZ1PSs91dA3b9fBuxBGdSMh3UnZCxTLwAiQhcYAVd9LWpv32OpWEjfeex7
	vToRz27g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xejeu-00000003uHq-2rAE;
	Sat, 19 Dec 2026 01:54:52 +0000
Received: from mail-pj1-x102f.google.com ([2607:f8b0:4864:20::102f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xejer-00000003uH5-1JFj
	for linux-mediatek@lists.infradead.org;
	Sat, 19 Dec 2026 01:54:51 +0000
Received: by mail-pj1-x102f.google.com with SMTP id 98e67ed59e1d1-3b9b4c43f12so43779a91.1
        for <linux-mediatek@lists.infradead.org>; Fri, 18 Dec 2026 17:54:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797645286; x=1798250086; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kJkfursq7Qor2ujlhe7hJ/qAvZYFXWPHqfpQUJT88Gc=;
        b=PFnBwIvlEHXS4t8FVNkon+E8g1GGJVGUuNTnU9GDBlvwM4uZ7KPlkBg5J3GdZ8YbWO
         XaSZRInQ4A7v3eo+Kv3etCXupVmCedImN7X+o1psFXR9ECS5OLfgCV7S8U8GbGTG5dRe
         2KsF3nCLmoD7obkPsmKx0D3KYQnGjEW6Klx58ZNrdf4zoh+fwTr0cB8sRe3J53j4ifiq
         TTJ51hCfvn92YUipgyhJnoHe2Sk89+xMuv/mFQfrBGd/hQxylXdta5r4qOlPFUqXAxE3
         RzeAMHkNb3o35lKFwj5uIgERt68/NTFsV9+x4Wn7RSYSFIzUbK6upXOz+GuRQxv0fuwC
         kerA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797645286; x=1798250086;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kJkfursq7Qor2ujlhe7hJ/qAvZYFXWPHqfpQUJT88Gc=;
        b=ELQJ+JgghQ+Pwb26bahXDZiXWkH1YmeIIVvofbCalHQmFYReYYP2jEOp7yzQE7TZYG
         K5+XjO/3Dl0h56jbKBjGKTYXXHyBuzJ6TlS8uRFJlS8puE05WMzktFwHfSF2vRySHmSa
         kMXu5gZHBSbwOuX2ZHKQa8P2Z6UCu4xgIUgUJ+VN16aMHvIqm35F7qyh345LPhSJC0ed
         npn1pC2R9O4NQZdjyJCvwfS2ob5JFzS/brUGvYzYZpg+uTwXucuNErwKgF1uUetDLHRR
         da5pNQX5VvDAxuEDuVRUa17WRNwRQisa5rky4H+pB4Jpo8u2LO126zvGWeeYu4qWCKAL
         zicw==
X-Forwarded-Encrypted: i=1; AL+hErGGE6vAiOgjxTIg6BudbzwZ1hHo1k0CRYLmsy5FVws3haEor7K41euG+4QLm9a1i/i1HAuNUkmdLJjKZKFuig==@lists.infradead.org
X-Gm-Message-State: AB4q+uE03mHtjJEU//NQniFWxdhJ7e4vAkjwaUukwxk8jTBmEs2Tj/SU
	XZxd6Flexxwx20i7dN/RGbooIqe7flk4fgRFU1w25Epy3paVHhz31dli
X-Gm-Gg: AZFdTZd2pjsmPjNmw1FL5LbCmRQwZlR7TX/ZI+oFsXhpg1xnH3UG8SXFOB2p3t0G3PN
	i9yZS5pvCvNFdB50yZm07EsrtUu2isVo3z/thQ/a1EiuSUpWNREH3y0tqntxP9evQkSI7XsMgV9
	HklmcGM9FjjPxVWNkk7oE/yjykCdCdWSmHv5IZaktqQvV5E5WdnZF8DHDvL1b+K0AduxqjHjpqq
	h6vAUHbyPyh24FRiZC/syKs5siiC6kevHHvoHZ12OpdKqxJWajBtxK5IGLtxUubkG3qYmNSmd9B
	f6YYcCtYhpjz1CwLaSAGQ/5zqKAoxi+dKFIKvOsvuJKIMIPbr9soZdZ5Lg6vzPx7KFlkQCh/23M
	lm4BOj0kqbPzOey2N2q3wl6rialdGX4OYrseSodFhx48RAbrl6WpDfVFxG9pIvBQaejw9FeQvvH
	EQQr1rRq5pyJAETMwQ5cbzL0nAaPJP/7tGpeABsPSXdFxLFmaK3XIVtbAw4CPL3r1AV2TjRC8Gh
	KhBwcykRWrYZ4AxSei1lfr9zA14fD3FKuhqNQ6K74iNq+wgmzCrBH9zdRZqTTT7kMSgCZTNFIdt
	lq3LI+lBNT2t7mxTtuIizF52WrSP39CG2VZjmCWvlvGEq//+2l3Mmnq87UcllEUQJjwl
X-Received: by 2002:a17:90b:5343:b0:3ab:3437:554f with SMTP id 98e67ed59e1d1-3b9b691616fmr166026a91.29.1797645286379;
        Fri, 18 Dec 2026 17:54:46 -0800 (PST)
Received: from MacBookAir.realtek ([175.142.72.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b5f6cfsm1599325a91.17.2026.12.18.17.54.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 17:54:45 -0800 (PST)
From: Dracen W <dracen1111@gmail.com>
To: Chun-Kuang Hu <chunkuang.hu@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>
Cc: David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	dri-devel@lists.freedesktop.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Dracen W <dracen1111@gmail.com>
Subject: [PATCH] drm/mediatek: gamma: Disable LUT when gamma_lut is NULL
Date: Sat, 19 Dec 2026 09:53:24 +0800
Message-ID: <20261219015324.18783-1-dracen1111@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_175449_414753_59D8A023 
X-CRM114-Status: GOOD (  13.56  )
X-Spam-Score: -1.9 (-)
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When userspace clears the CRTC GAMMA_LUT property (setting state->gamma_lut
to NULL, e.g. when resetting software dimming or night light back to 100%),
mtk_gamma_set() currently returns early without updating DISP_GAMMA_CFG.
As a result, GAMMA_LUT_EN remains set and the previously programmed LUT
stays active in hardware indefinitely.

Clear GAMMA_LUT_EN when state->gamma_lut is NULL, and re-enable
GAMMA_RELAY_MODE unless dithering is active in the same block (MT8173,
where BIT(2) is GAMMA_DITHERING and setting GAMMA_RELAY_MODE would bypass
dithering as well). On SoCs without integrated dithering, also clear
GAMMA_LUT_TYPE so DISP_GAMMA_CFG returns cleanly to relay mode.

Fixes: 2f3f4dda747c ("drm/mediatek: Add gamma correction.")
Signed-off-by: Dracen W <dracen1111@gmail.com>
---
Tested on MediaTek MT6768 (compatible = "mediatek,mt8183-disp-gamma",
!has_dither path): dimming via GAMMA_LUT and resetting back to 100%
(GAMMA_LUT = 0) now immediately restores full brightness, including
across DPMS off/on cycles, with no dmesg errors.

Note: I do not have MT8173 hardware locally, so the has_dither guard
preserving GAMMA_DITHERING is based on mtk_gamma_config() /
mtk_dither_set_common() inspection. mtk_aal_gamma_set() in
mtk_disp_aal.c appears to have a similar early return when
state->gamma_lut is NULL, left untouched here as I cannot test it on
MT8173 hardware.

 drivers/gpu/drm/mediatek/mtk_disp_gamma.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/mediatek/mtk_disp_gamma.c b/drivers/gpu/drm/mediatek/mtk_disp_gamma.c
index 787f68e..51937b7 100644
--- a/drivers/gpu/drm/mediatek/mtk_disp_gamma.c
+++ b/drivers/gpu/drm/mediatek/mtk_disp_gamma.c
@@ -124,9 +124,18 @@ void mtk_gamma_set(struct device *dev, struct drm_crtc_state *state)
 	struct drm_color_lut *lut;
 	unsigned int i;
 
-	/* If there's no gamma lut there's nothing to do here. */
-	if (!state->gamma_lut)
+	if (!state->gamma_lut) {
+		cfg_val = readl(gamma->regs + DISP_GAMMA_CFG);
+		cfg_val &= ~GAMMA_LUT_EN;
+		if (!gamma->data->has_dither) {
+			cfg_val &= ~GAMMA_LUT_TYPE;
+			cfg_val |= GAMMA_RELAY_MODE;
+		} else if (!(cfg_val & GAMMA_DITHERING)) {
+			cfg_val |= GAMMA_RELAY_MODE;
+		}
+		writel(cfg_val, gamma->regs + DISP_GAMMA_CFG);
 		return;
+	}
 
 	num_lut_banks = gamma->data->lut_size / gamma->data->lut_bank_size;
 	lut = (struct drm_color_lut *)state->gamma_lut->data;
-- 
2.54.0 (Apple Git-157)


