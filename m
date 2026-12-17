Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFF20606A31D
	for <linux-mediatek@archiver.kernel.org>; Thu, 17 Dec 2026 09:49:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Gdjt37zy;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=HotsTgqT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Zo9NZLbiaJK4hUdOKzkfIjTYnkOczr2DA6wLEsLBwIc=; b=Gdjt37zymYypdGmomCKczmJOrY
	RhNqQ32V7+XT5sWJU8kndMh3MQtJ1t1zOoybCNPF/J/tQT8GCH6iz1XYnOJe59rQKOKn2JbMDfp1R
	7Z7cZRF+a8foEvEStb/Dtljnk5oiaYDsFK7hgCgBqX6eQO554cTYbkPcRBV9rahn8Uh53Tstax1tX
	fcP/0c9MpbX9tQ1VXUBub/nOxH913SqSPbcxvWN7X1F9iWrFJcfgG7TwgyX/8nDd85WeP+xUEfpja
	HM1iOW3khph7v94EkCUUMjhZVgaMvAJHvK4BrfRkemL7T/TpC+WOkGUD+Mm+FH1VzUQ7nCpbLKv0n
	1c77TG0w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe87B-0000000GHdo-1oyA;
	Thu, 17 Dec 2026 09:49:33 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe878-0000000GHd7-2Kps;
	Thu, 17 Dec 2026 09:49:32 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797500967;
	bh=s9j6cvpT40hpZKGRF9oOpr3SZKI+a1Kn+RJVcszXJlI=;
	h=From:To:Cc:Subject:Date:From;
	b=HotsTgqTtvTnbA6A7aahQslcBfyJqrS+1USgszUFonoUu/EHE9uvTtDYbV/WOOM+5
	 Sc9rFdd7LibQxG6rF66/3lD8js34L0Kc5q3hbCmT+P+m6HkGXcS1qXqCDoek/+Yby0
	 fruBuXG+BvVPqtIejPOFSEf7mJ67ADkk6lXoEYMvyH0Uy7bF3apofN02vwO41xEhSC
	 BJMwAJIXxeIAcpr8DsCi6DQtBttAFkqheiTxHxPEFtRoDxPS5o4QkU7eO+AiwUsFto
	 MnEgUB7COnhgDe7peKa1vzgEpPJukecsL5dklzgu6BYdGxL7BvlMwapjz8ezzxlX9U
	 4fm/L1csLb4/w==
Received: from vignesh-thinkpad.. (unknown [100.64.0.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: vignesh)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id D21E217E0311;
	Thu, 17 Dec 2026 10:49:23 +0100 (CET)
From: Vignesh Raman <vignesh.raman@collabora.com>
To: dri-devel@lists.freedesktop.org
Cc: daniels@collabora.com,
	valentine.burley@collabora.com,
	helen.fornazier@gmail.com,
	airlied@gmail.com,
	simona.vetter@ffwll.ch,
	dmitry.baryshkov@oss.qualcomm.com,
	lumag@kernel.org,
	robdclark@gmail.com,
	robin.clark@oss.qualcomm.com,
	linux-mediatek@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	amd-gfx@lists.freedesktop.org,
	linux-arm-msm@vger.kernel.org,
	freedreno@lists.freedesktop.org,
	intel-gfx@lists.freedesktop.org,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v1 0/2] drm/ci: remove rk3399 jobs and uprev mesa
Date: Thu, 17 Dec 2026 15:19:09 +0530
Message-ID: <20261217094916.3260449-1-vignesh.raman@collabora.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_014930_790861_0B8F2464 
X-CRM114-Status: UNSURE (   8.92  )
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series removes the rk3399-gru-kevin jobs from drm-ci, as these
devices have been retired from the LAVA lab and uprev mesa.

Pipeline: https://gitlab.freedesktop.org/vigneshraman/msm/-/pipelines/1824016
MR: https://gitlab.freedesktop.org/drm/msm/-/merge_requests/261

Vignesh Raman (2):
  drm/ci: Remove rk3399 jobs
  drm/ci: uprev mesa

 drivers/gpu/drm/ci/build.sh                   |   3 +-
 drivers/gpu/drm/ci/build.yml                  |  24 +--
 drivers/gpu/drm/ci/container.yml              |   8 +
 drivers/gpu/drm/ci/gitlab-ci.yml              |  18 +-
 drivers/gpu/drm/ci/image-tags.yml             |   6 +-
 drivers/gpu/drm/ci/test.yml                   |  21 --
 .../gpu/drm/ci/xfails/amdgpu-stoney-fails.txt |  11 +-
 drivers/gpu/drm/ci/xfails/i915-amly-fails.txt |   6 +-
 drivers/gpu/drm/ci/xfails/i915-amly-skips.txt |   1 +
 drivers/gpu/drm/ci/xfails/i915-glk-fails.txt  |  27 +--
 drivers/gpu/drm/ci/xfails/i915-glk-skips.txt  |   1 +
 drivers/gpu/drm/ci/xfails/i915-jsl-fails.txt  |   8 +-
 drivers/gpu/drm/ci/xfails/i915-jsl-skips.txt  |   1 +
 drivers/gpu/drm/ci/xfails/i915-tgl-fails.txt  |   1 -
 drivers/gpu/drm/ci/xfails/i915-tgl-skips.txt  |   2 +
 drivers/gpu/drm/ci/xfails/i915-whl-fails.txt  |  14 +-
 drivers/gpu/drm/ci/xfails/i915-whl-skips.txt  |   1 +
 .../drm/ci/xfails/mediatek-mt8183-fails.txt   |  17 +-
 .../drm/ci/xfails/msm-sm8350-hdk-fails.txt    |   4 +
 .../drm/ci/xfails/panfrost-rk3399-fails.txt   |   3 -
 .../drm/ci/xfails/panfrost-rk3399-flakes.txt  |   6 -
 .../drm/ci/xfails/panfrost-rk3399-skips.txt   |  27 ---
 .../drm/ci/xfails/rockchip-rk3288-fails.txt   |   3 +-
 .../drm/ci/xfails/rockchip-rk3399-fails.txt   |  76 --------
 .../drm/ci/xfails/rockchip-rk3399-flakes.txt  | 181 ------------------
 .../drm/ci/xfails/rockchip-rk3399-skips.txt   |  26 ---
 .../drm/ci/xfails/virtio_gpu-none-fails.txt   |  21 +-
 drivers/gpu/drm/ci/xfails/vkms-none-fails.txt |   6 +-
 28 files changed, 84 insertions(+), 439 deletions(-)
 delete mode 100644 drivers/gpu/drm/ci/xfails/panfrost-rk3399-fails.txt
 delete mode 100644 drivers/gpu/drm/ci/xfails/panfrost-rk3399-flakes.txt
 delete mode 100644 drivers/gpu/drm/ci/xfails/panfrost-rk3399-skips.txt
 delete mode 100644 drivers/gpu/drm/ci/xfails/rockchip-rk3399-fails.txt
 delete mode 100644 drivers/gpu/drm/ci/xfails/rockchip-rk3399-flakes.txt
 delete mode 100644 drivers/gpu/drm/ci/xfails/rockchip-rk3399-skips.txt

-- 
2.47.3


