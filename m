Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95D61606A336
	for <linux-mediatek@archiver.kernel.org>; Thu,  3 Dec 2026 13:55:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2yln8/fv;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ixbhbELK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:To:From:Reply-To:Cc:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=DqBjnRPBYcfx0TCMT5JeDzBRgnY6Ao7FOBU2JCBB7Qw=; b=2yln8/fvg0WEA9Ox2CYac1/YyV
	22dO7jbzUX6BNBbahVhxfIxxhD70tr+aUmFBsnrpoU7PWJGTcoxk9sypkoltlOYPCxdSQA22GmMce
	Veh47VwCtqMxa1Wk2RBh3aBL1ag7lc+sJB5ZpcQ8v9yrQUV4YHz7JfojJI3iqqNFM/UNsAE7pt5dm
	mfC97k5kevwRzQj0z0AzedXX1R0G9k2WenY66WI1BKumgrlOliQO++0Vkz1ImmlG2hsHUw/g+LbS8
	MDbE+kgiVf0sPVaznRDFfuSA/d2XZvsFd7pUFNfXv3sxcH89zb5LAw0z/m8HzyAwT+2TNDxFvAF6b
	7pHHAwWw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7HJ-0000000Ep6x-2Lmw;
	Thu, 03 Dec 2026 13:55:17 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ7HI-0000000Ep6m-1JDf
	for linux-mediatek@lists.infradead.org;
	Thu, 03 Dec 2026 13:55:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 77FD361220;
	Thu,  3 Dec 2026 13:55:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 925961F000C1;
	Thu,  3 Dec 2026 13:55:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796306115;
	bh=DqBjnRPBYcfx0TCMT5JeDzBRgnY6Ao7FOBU2JCBB7Qw=;
	h=From:To:Subject:Date;
	b=ixbhbELKmo3JSqNNO8WgXdVuoDCjADTaIWZBEx2INsWSXPXxoZzX5YCL4LgZ1HI+b
	 0R+rRRY7DzvXzduEF25WKkEEgRrge0bLf1T2fXeV6VpsIS+fzh2KNYsyDvD5aLwgnS
	 sOLL5YTWJp1BN55D4SXLV7XQ4VW+Ok/PttEBqVRb8ftjXdtTQXXC8Kd0km5F8i0Lh7
	 G3YDjT1HruiVLhq/GOp3fRlEZrZZ9EKBTN/+L4Rdtzoi8XP41M575ku555wl59wx87
	 6yM0SGySmtAknQynsU+EuMtMaHAj7tXxUVrXkjeq68qY6fCIIMmv18/3PINYQlTGJt
	 gus3eiA9efF4Q==
From: Chun-Kuang Hu <chunkuang.hu@kernel.org>
To: David Airlie <airlied@linux.ie>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	linux-mediatek@lists.infradead.org,
	Luca Leonardo Scorcia <l.scorcia@gmail.com>,
	zoan37 <agentzoan@gmail.com>,
	Ben Grisdale <bengris32@protonmail.ch>,
	Yige Jiang <yigejiang86@gmail.com>,
	Fei Shao <fshao@chromium.org>,
	Roman Vivchar <rva333@protonmail.com>,
	Zi-Hao Huang <zi-hao.huang@mediatek.com>,
	Haoxiang Li <haoxiang_li2024@163.com>,
	Ian Rogers <irogers@google.com>,
	Ilia Snezhkov <iasnezhkov@gmail.com>,
	Ryan Brue <ryanbrue.dev@gmail.com>
Subject: [GIT PULL] mediatek drm fixes - 20261203
Date: Thu,  3 Dec 2026 13:55:09 +0000
Message-ID: <20261203135509.13254-1-chunkuang.hu@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-23.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,INCLUDES_PULL_REQUEST,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi, Dave & Sima:

This includes:
1. mtk_hdmi: Set tz_disabled for mt8167
2. mtk_hdmi: Improve the secure output bit toggle
3. mtk_crtc: Look up connector routes in the CRTC's own mmsys
4. mtk_crtc: Skip the empty connector route slot in destroy
5. mtk_crtc: Pick the connector route on every CRTC enable
6. dsi: Fix handling of long packet reads
7. Keep the mutex node reference across deferred binds
8. Validate gamma_lut size
9. mtk_dsi: do not enable HS clock in pre-enable for LPM panels
10. dsi: Don't let a signal cut the IRQ wait short
11. dp: Unregister child devices on probe failure
12. mtk_hdmi_common: Fix clock reference leaks
13. Initialize ret in mtk_drm_of_ddp_path_build()
14. dsi: return tx_len for write transfers in mtk_dsi_host_transfer()
15. ovl: Report coverage blending on older SoCs

Regards,
Chun-Kuang.

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/chunkuang.hu/linux.git tags/mediatek-drm-fixes-20261203

for you to fetch changes up to 7f98ed92a6938cc40e20fae551ab8c2fa7db40cc:

  drm/mediatek: ovl: Report coverage blending on older SoCs (2026-12-03 13:24:42 +0000)

----------------------------------------------------------------
Mediatek DRM Fixes - 20261203

1. mtk_hdmi: Set tz_disabled for mt8167
2. mtk_hdmi: Improve the secure output bit toggle
3. mtk_crtc: Look up connector routes in the CRTC's own mmsys
4. mtk_crtc: Skip the empty connector route slot in destroy
5. mtk_crtc: Pick the connector route on every CRTC enable
6. dsi: Fix handling of long packet reads
7. Keep the mutex node reference across deferred binds
8. Validate gamma_lut size
9. mtk_dsi: do not enable HS clock in pre-enable for LPM panels
10. dsi: Don't let a signal cut the IRQ wait short
11. dp: Unregister child devices on probe failure
12. mtk_hdmi_common: Fix clock reference leaks
13. Initialize ret in mtk_drm_of_ddp_path_build()
14. dsi: return tx_len for write transfers in mtk_dsi_host_transfer()
15. ovl: Report coverage blending on older SoCs

----------------------------------------------------------------
Ben Grisdale (1):
      drm/mediatek: dsi: Fix handling of long packet reads

Fei Shao (1):
      drm/mediatek: Validate gamma_lut size

Haoxiang Li (2):
      drm/mediatek: dp: Unregister child devices on probe failure
      drm/mediatek: mtk_hdmi_common: Fix clock reference leaks

Ian Rogers (1):
      drm/mediatek: Initialize ret in mtk_drm_of_ddp_path_build()

Ilia Snezhkov (1):
      drm/mediatek: dsi: return tx_len for write transfers in mtk_dsi_host_transfer()

Luca Leonardo Scorcia (2):
      drm/mediatek: mtk_hdmi: Set tz_disabled for mt8167
      drm/mediatek: mtk_hdmi: Improve the secure output bit toggle

Roman Vivchar (1):
      drm/mediatek: mtk_dsi: do not enable HS clock in pre-enable for LPM panels

Ryan Brue (1):
      drm/mediatek: ovl: Report coverage blending on older SoCs

Yige Jiang (1):
      drm/mediatek: Keep the mutex node reference across deferred binds

Zi-Hao Huang (1):
      drm/mediatek: dsi: Don't let a signal cut the IRQ wait short

zoan37 (3):
      drm/mediatek: mtk_crtc: Look up connector routes in the CRTC's own mmsys
      drm/mediatek: mtk_crtc: Skip the empty connector route slot in destroy
      drm/mediatek: mtk_crtc: Pick the connector route on every CRTC enable

 drivers/gpu/drm/mediatek/mtk_crtc.c        | 26 +++++++++++++++++++-------
 drivers/gpu/drm/mediatek/mtk_disp_ovl.c    | 20 +++++++++++---------
 drivers/gpu/drm/mediatek/mtk_dp.c          | 20 +++++++++++++++-----
 drivers/gpu/drm/mediatek/mtk_drm_drv.c     |  3 +--
 drivers/gpu/drm/mediatek/mtk_dsi.c         | 20 +++++++++++++-------
 drivers/gpu/drm/mediatek/mtk_hdmi.c        |  3 ++-
 drivers/gpu/drm/mediatek/mtk_hdmi_common.c |  6 +++---
 drivers/gpu/drm/mediatek/mtk_hdmi_regs.h   |  1 +
 8 files changed, 65 insertions(+), 34 deletions(-)

