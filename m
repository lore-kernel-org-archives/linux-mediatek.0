Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6606606A333
	for <linux-mediatek@archiver.kernel.org>; Sun, 20 Dec 2026 11:08:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OJtnPlgW;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KKlU9p/t
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=7icNefcRjM+HvBAPBFwgglvvx4WG3/d10TibGWVkD+4=; b=OJtnPlgWb8vm7nHA08J8NZzoqR
	MT6YNPZmbUwi6nzcERJGrHDP4mRWtNefm5DMoOdO8Q5fSlhO5G1yVhGpIGCXo4b8nK+F1NGHr6xCJ
	5X7G4Md0rNAUe+UelIxgqpWSGzIFZ9MYKFJnD8IIj/1oAVhhFXGWNl/FPJ1Ae4vbs/1zoU93ZdB/o
	S51vp6dy4+ry46fvWVvGxj+8yilzbeGTwCyKxvaCRufAtM5xIOn+qKlCFvXixxMGzOMd10SBc5ndN
	OEzvDtV/ASyKPvAH1dW/o3DPZYdbP/8zjU99FAVcOTSFnhjYrUBxZTe3ci7f9qUmqLH2hFOQGQmzQ
	C2C+hiqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfEm1-000000066V5-1nLC;
	Sun, 20 Dec 2026 11:08:17 +0000
Received: from mail-pj1-x1032.google.com ([2607:f8b0:4864:20::1032])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfEly-000000066UD-2vNx
	for linux-mediatek@lists.infradead.org;
	Sun, 20 Dec 2026 11:08:16 +0000
Received: by mail-pj1-x1032.google.com with SMTP id 98e67ed59e1d1-3b95ca1837dso1535671a91.3
        for <linux-mediatek@lists.infradead.org>; Sun, 20 Dec 2026 03:08:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797764894; x=1798369694; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7icNefcRjM+HvBAPBFwgglvvx4WG3/d10TibGWVkD+4=;
        b=KKlU9p/tDGy3YvbOK6dPMk/vrptJqJFFZ+7iN6L5jdOObYPJpUWRANuy6HGBqoQwHz
         TitXLvHgtkrr8TaMjr4aw+VPW6UQUP6MUBdLcMUNQSuiaq/WX3V6Ryn7Ivs+2PeDSL0v
         5TNChYl74jLebtVI9Z4WuxVVmqxYiWp5x0VIM5LtP0Y7UIe8N731A+7VL/Kw/riGKwFq
         yshYTanyPBV9AKgnW3WzHXfj+NHf9md4o/MAAMFaGiLxAwmC3k7Y0RaaGRgTt39Xrsz8
         wEmnK0OzftnliNBxxMHGUBGcwTpk8I/4cj+wdklLbuqp/u3k8FTaHztJocHV2iKwP984
         a/pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797764894; x=1798369694;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7icNefcRjM+HvBAPBFwgglvvx4WG3/d10TibGWVkD+4=;
        b=1gKRr0pwgLLQqgDu3b359fOYx4Cy3N1bE3VbXc+NgvKl60viRYEaiZkMMMit2Kecyv
         SV3lBTOUiksiB9hXTJZnLWdFWv0UEHkaUKugribJu56zFSpt1wOrFHHn03lGJ40aKKMs
         k8yhT5NV1+lM3ARo58/19CUygh8vwVjnKJlG/JoSEqlG64EWL/LRG+Two/4iEtB1kFWZ
         h8HOycZvrPhQAjDWVMcYV7vjPdB3ONWV/+onWEcO5srxX1/mvbwJurNdfjfVspYIgvi3
         U7WreU2yqmJI6aNJ4IsSxkRwfVTSDcdlDZ/cyTPzetGdgw7s4erepqrrIQSsfezkD+rB
         aKtw==
X-Forwarded-Encrypted: i=1; AL+hErFBRvhwPWFjpa6/q4sgxJB2nKDqumu+bdTgrj6pQ5BHDqleI0rSwbYCo+OqIoHqvO0OMST+Zzh+cl7JhBj5UA==@lists.infradead.org
X-Gm-Message-State: AB4q+uGg/M2o5XVndui7Pm08ehUFT/nOSvBPV/1gP//zJFgjo+9Jwpw5
	nDL6vjBE7irTMa9vpF+uMOoPZW/LkQlDAz94K95UM7v7i7RML+p0jq0LlbVIOI6paXwz6w==
X-Gm-Gg: AZFdTZdegyAT32Cl2oxmKV17TIv8Wvv8jFM9xwl2K5uaROOj6leKLc8N/2MaltpLIaU
	m7U+7gWEc0M7YlpyKS1XpXycD+T3YTt1bKEuWba7+amIloqNZgSrrHLF2suUSUkgiHFzZ7FqvR3
	t9Mvwg4rFJdr9UM+2uJjXPgHal8+Kgb30Y37jrw9zEftACq2DKho3DicOu4//zTe/1+GItMhasd
	vWtnwdvfgpQlBWe1yZ2PbNbMThQu2YzUgGIUhsHhMSZxgX9m0xeEKJA4/13NxD4+lQU3as/zacw
	UqoJuUkRq+A3fZg47HIyU100FBfiBQZii+vKGUsSPa3d+PDJ8lpWnEap+KITfV227RAMpT4pQy/
	RnQI4V3MoW4pDgp3T3VKOW0AHMBteN1h/ezAj11iMYFFRL26WbUA/wsgYTWbyd4983Gudg+fVT6
	FVId3Z2jtJ94WhYMavvRjZ3+3qLyQSxDLROyUk3tuQSnTYtXDWWuUhYsqBBnuM5EHDx8GVYokAx
	RHJvrQyK5Z3YL0RJF+YqOCwna3LABpAoi1prdi6Ba4akZSwiwacFmRJ6Vd0baPS0pmXS0ArY9jq
	WSWxjDKO8DYZ1yCLbaCPBGhp1y/tMovVMPlBQgQwxL61xLBf/CrWBtnVwG1vCw==
X-Received: by 2002:a17:90b:2804:b0:3b9:ba79:fcd0 with SMTP id 98e67ed59e1d1-3b9ba7a017dmr2329503a91.15.1797764893615;
        Sun, 20 Dec 2026 03:08:13 -0800 (PST)
Received: from localhost ([47.82.67.168])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b060bc78sm6482141a91.6.2026.12.20.03.08.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 03:08:13 -0800 (PST)
From: Guangshuo Li <lgs201920130244@gmail.com>
To: nicolas.dufresne@collabora.com,
	tiffany.lin@mediatek.com,
	andrew-ct.chen@mediatek.com,
	yunfei.dong@mediatek.com,
	mchehab@kernel.org
Cc: hverkuil+cisco@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	linux-media@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: [PATCH v2] media: mediatek: vcodec: fix decoder child device leaks
Date: Sun, 20 Dec 2026 19:08:04 +0800
Message-ID: <20261220110804.47045-1-lgs201920130244@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_030814_791750_83E7FB5C 
X-CRM114-Status: GOOD (  10.41  )
X-Spam-Score: -1.8 (-)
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
	FREEMAIL_FROM,FROM_LOCAL_DIGITS,FROM_LOCAL_HEX,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mtk_vcodec_probe() populates decoder hardware child platform devices via
of_platform_populate() when dev->vdec_pdata->is_subdev_supported is set,
but neither the probe error path (err_reg_cont) nor
mtk_vcodec_dec_remove() calls of_platform_depopulate().

If a later probe step such as video_register_device() or media
controller registration fails, or when the parent decoder driver is
removed, the child platform devices remain registered with
subdev_dev->main_dev pointing to the torn-down parent state.

Call of_platform_depopulate() in err_reg_cont after destroying
decode_workqueue, and in mtk_vcodec_dec_remove() after destroying the
workqueues and unregistering the media and V4L2 devices so no queued
decode work or open file handle can access the child subdevices during
teardown.

Fixes: c05bada35f01 ("media: mtk-vcodec: Add to support multi hardware decode")
Cc: stable@vger.kernel.org
Signed-off-by: Guangshuo Li <lgs201920130244@gmail.com>
---
Changes in v2:
  - Rebase onto mainline after commit ceb6e96122e1 ("media: mediatek:
    vcodec: destroy core workqueue on remove").
  - Keep destroy_workqueue() first in mtk_vcodec_dec_remove() (and
    before of_platform_depopulate() in err_reg_cont) as requested by
    Nicolas Dufresne, depopulating the child subdevices after V4L2
    unregistration.
  - Compile-tested with W=1 (CONFIG_VIDEO_MEDIATEK_VCODEC=m); not tested
    on MediaTek hardware.
  - Link to v1: https://lore.kernel.org/linux-media/20260921090808.336112-1-lgs201920130244@gmail.com/

 .../platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.c   | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.c b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.c
index 426d060d937c..9ba38ef3982f 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.c
+++ b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.c
@@ -520,6 +520,8 @@ static int mtk_vcodec_probe(struct platform_device *pdev)
 	if (dev->vdec_pdata->uses_stateless_api)
 		media_device_cleanup(&dev->mdev_dec);
 	destroy_workqueue(dev->decode_workqueue);
+	if (dev->vdec_pdata->is_subdev_supported)
+		of_platform_depopulate(&pdev->dev);
 err_event_workq:
 	v4l2_m2m_release(dev->m2m_dev_dec);
 err_dec_alloc:
@@ -587,7 +589,9 @@ static void mtk_vcodec_dec_remove(struct platform_device *pdev)
 
 	mtk_vcodec_dbgfs_deinit(&dev->dbgfs);
 	v4l2_device_unregister(&dev->v4l2_dev);
-	if (!dev->vdec_pdata->is_subdev_supported)
+	if (dev->vdec_pdata->is_subdev_supported)
+		of_platform_depopulate(&pdev->dev);
+	else
 		pm_runtime_disable(dev->pm.dev);
 	mtk_vcodec_fw_release(dev->fw_handler);
 }

base-commit: d89e1d186ec9271bf78e62771779e9fc03bf0fc3
-- 
2.43.0


