Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0E71606A687
	for <linux-mediatek@archiver.kernel.org>; Tue, 29 Dec 2026 14:24:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fh8Zzfab;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Pka+0pKy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=LRbjIhL3jDrfhNThO4dRzZJipMlWWL7XdpjHzafp+94=; b=fh8ZzfabT7eHb6fHAYmK7oc8pd
	viEPG0/ZA/wAQ0yK9F1ORWVI/ioAkiaNyj9PBynCZqmf8TPbqkPGzSMCJWvqp8vJNv4UqBxGA3bQd
	pahsE0oyEPnD5q15aaNJ3doKR5MtN01OFjUS86CEpz14egnNSkHOdxjCA+/+DzZHHvpdqyPD6dknn
	YVVQdOfg5NFNhaUl1p8IMqn+RBh6ot3266pKNK9G7zj06FsdTOxIQdOt9GJWcn22At+Sp+713ywKw
	PAAFSoNzAxSGPtLQc3ZQpiT1DwNQSb38lBKxd/+mVR9dakkKZ3MN/d6x1sSf9nWiOz8eBcMJIabXB
	angZaXng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiY7y-000000044Ir-2OZ2;
	Tue, 29 Dec 2026 14:24:38 +0000
Received: from mail-dl1-x122d.google.com ([2607:f8b0:4864:20::122d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiY7w-000000044Hz-2kbh
	for linux-mediatek@lists.infradead.org;
	Tue, 29 Dec 2026 14:24:37 +0000
Received: by mail-dl1-x122d.google.com with SMTP id a92af1059eb24-1cd844d8719so1411777c88.1
        for <linux-mediatek@lists.infradead.org>; Tue, 29 Dec 2026 06:24:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1798554275; x=1799159075; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LRbjIhL3jDrfhNThO4dRzZJipMlWWL7XdpjHzafp+94=;
        b=Pka+0pKyDznRK4Nv4nFLz5AbaGccNa/VtP3uDktlRFUbooLel6lsRvL1/jrfZDegVT
         RHoGohKIGav9U1aIBCkjjtpQuVB12DF9XdPeiXv1y3aqHHewah4bxn2LvJt60jdd7L1l
         rV4J+1kK5b0dx3hmd0i7YGFGoBY/7G8yjn7XU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798554275; x=1799159075;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=LRbjIhL3jDrfhNThO4dRzZJipMlWWL7XdpjHzafp+94=;
        b=tsnQveNfGtrTHsVhi0T3lUTWRWGtaVQ015ljf8MhLqeWRfMHr+gslZp1j4lF8Ewa2w
         1PX6z6GPNYtKcqsZLheMOE0ay97G2wtIX8iFfY2crCVvHSHhtFW+7E7BPz9FEDDBqgir
         jS2sKXo6HJgM45hZ6hP9OCuukvVyUC3AGycNMY/T4szo9y+7/glJ6s2BWJVN30DaCLQa
         4tiJw0VOjoDt5cHzaa1dGU0Cd+yDBvVEfRWAEGFv188EAf9DpecLIO8Gp3Ex7WMqhzGC
         qIK5WOf/hkQpLegc4855TmxhztOSF/wtFaYoncHU1BvS/CIs/jcZ9Se3Rb+6V7dwVYBV
         mhCw==
X-Forwarded-Encrypted: i=1; AL+hErEMYvkdKD1UhQD9AykjNt3eechZV/FqIW/aoL0IZJrnDJ2VBmfSAZ6fiHdqA00b38RiS521Ax7rjkQqt9lbRw==@lists.infradead.org
X-Gm-Message-State: AB4q+uE8xyunWHhZaCh8OGFVtMzKtgzPHXzWohwIWFPtVMzItXp83DXY
	SeXEs55IepwLnhdv1/744sk1ItgKYMg1RPGbzy6AcXmK11ZVTmIKpHv5PTNr1mKOuA==
X-Gm-Gg: AZFdTZdafZF3c5c6k1JxGQzw9NiRL7x5DEt+QATa+a54SPLfF5i9aNYdNNr8KXoJOI8
	iDMMzhIFeUFKa9Qt3+sgh5ewSPkANyxp3+FL80PtTfgBc9lGgtmoV6MqOw20gv9XVd11gBsWcf3
	9Dv0nR6pdEGDBJ5rG4k7IAU27WxcoZQuq04grh2iPtrp8OgK6mMxm/TFuA/MNKJ010EkfBeFLHY
	/k9hAfFRih7Va/wYulppf4odJh5hZoAZfyMaVc2mwv5bT93agPIvyKQcrnziwkAf9HIP2RJU19M
	RJJNS44WL3GXjtTcNSKx1lK2Q4SBDpdgv0xoZ1IfiNqHPXoSOF/KdyN+Il50U7TIXoUc9DRse4m
	3YDpAP7PKVW28888LRUI1Qrczk8amVFyHI11bbh994Kz9LIb6thZQmUAjPXLRAs3XcpYMUZ1q/X
	E7bjlt2zczOLTyCU/b0WItqfCVNT45JwVAwxSrEJ0WhjZ4HdDJzjbOeiOjDypzLqZeGdFCc1QzL
	yymolGMypW9dybhNV66Ap14pNWc2UI7upCKuy5+jg24EDK5yX3WT/gxQbTRxA0diVfVpzzSx5Wc
	hTR6C2qWIWbKtJd4W+7srMsssKHXErr8S/LZFWhMdG8IYtsuwV7504ettT/1aX+t08q1gI2Tpm5
	d84UA+lXKCaHnez+xHHhQSU8AYt/XGZ8t/455TC+D
X-Received: by 2002:a05:701a:cc94:20b0:1b7:8093:dd0b with SMTP id a92af1059eb24-1c9b2109cbamr19987769c88.1.1798554275323;
        Tue, 29 Dec 2026 06:24:35 -0800 (PST)
Received: from fshao-cloudtop.c.googlers.com (244.140.236.35.bc.googleusercontent.com. [35.236.140.244])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm80935728c88.2.2026.12.29.06.24.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:24:34 -0800 (PST)
From: Fei Shao <fshao@chromium.org>
Date: Tue, 29 Dec 2026 22:24:10 +0800
Subject: [PATCH] usb: xhci-mtk: re-enable host on suspend failure
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-b4-xhci-mtk-rollback-port-power-v1-1-5e2dd1d8af9b@chromium.org>
X-B4-Tracking: v=1; b=H4sIAInCM2sC/yXNQQ6CMBCF4auQWTuJTImNXsW4aMsgI0jJtCgJ4
 e5W3bzk2/xvg8QqnOBSbaD8kiRxKqgPFYTeTXdGaYuBjnSqiQh9g2sfBJ95QI3j6F0YcI6ay7x
 ZsTG2tfZsvHEdlMqs3Mn6e7je/k6Lf3DI3yzs+wcRvMupgwAAAA==
X-Change-ID: 20261222-b4-xhci-mtk-rollback-port-power-437d7793b3af
To: Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Mathias Nyman <mathias.nyman@intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_062436_702816_7A5E0343 
X-CRM114-Status: GOOD (  11.41  )
X-Spam-Score: -3.0 (---)
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org, linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If xhci_mtk_host_disable() fails, it returns an error without unwinding
the host controller and port power-down. Because xhci_mtk_suspend()
aborts on that error, the PM core skips xhci_mtk_resume() and leaves
them powered down, causing subsequent xHCI commands to time out and
attached USB devices to be lost.

Explicitly call xhci_mtk_host_enable() in the suspend error path to
restore the host state before restarting root-hub polling, and skip
restarting polling if re-enabling fails.

Fixes: 82dad9fb68fb ("usb: xhci-mtk: check return value in suspend/resume hooks")
Cc: stable@vger.kernel.org
Signed-off-by: Fei Shao <fshao@chromium.org>
---
 drivers/usb/host/xhci-mtk.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/host/xhci-mtk.c b/drivers/usb/host/xhci-mtk.c
index 45ec1e98c287..37a19c4a4a8f 100644
--- a/drivers/usb/host/xhci-mtk.c
+++ b/drivers/usb/host/xhci-mtk.c
@@ -763,13 +763,15 @@ static int __maybe_unused xhci_mtk_suspend(struct device *dev)
 
 	ret = xhci_mtk_host_disable(mtk);
 	if (ret)
-		goto restart_poll_rh;
+		goto enable_host;
 
 	clk_bulk_disable_unprepare(BULK_CLKS_NUM, mtk->clks);
 	usb_wakeup_set(mtk, true);
 	return 0;
 
-restart_poll_rh:
+enable_host:
+	if (xhci_mtk_host_enable(mtk))
+		return ret;
 	xhci_dbg(xhci, "%s: restart port polling\n", __func__);
 	if (shared_hcd) {
 		set_bit(HCD_FLAG_POLL_RH, &shared_hcd->flags);

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261222-b4-xhci-mtk-rollback-port-power-437d7793b3af


