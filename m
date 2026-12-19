Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D813606A332
	for <linux-mediatek@archiver.kernel.org>; Sat, 19 Dec 2026 05:30:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AgfDxlRK;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BdbHMAgV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EAuTJHLBp4dzWwfiTUePZ4rMDHaoWzWYvjfZyv9x4Rs=; b=AgfDxlRKK90mF6
	CCiC4FVk9EtgDy9zRi5/VL6BBc8vOlH++37N5jXe0VAfK9x6rDa3xrr7ekSm1WQwehn8hqADPLGB5
	7HCL59rSToGu9junt3c/9uj+aIMlrcdDzB3JwBD8qaUcA7GhPIATVFQ353TUe8895nT03gp11eKgo
	DizrNRnYq0UyRX/TDJ8kZveyAfyP2AZmf7tXWMnmCt1gUGNaAmZndWAYZBcoZv9pRYi2jnaYw7UCY
	nLUnMBfcTwt9K0AsHkAkxCRy9fu+Phul68al4mn2f6nbcYxpJC0BNuOqJehGHJxIz4BUhw/GLGIMp
	tQBynjwbRbz4GCQz5DhQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xen1T-000000045nJ-0zMR;
	Sat, 19 Dec 2026 05:30:24 +0000
Received: from mail-oo2-x0b.google.com ([2607:f8b0:4864:31::b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xen1F-000000045fO-1EWJ
	for linux-mediatek@lists.infradead.org;
	Sat, 19 Dec 2026 05:30:10 +0000
Received: by mail-oo2-x0b.google.com with SMTP id 006d021491bc7-71baaabbbb1so863483eaf.1
        for <linux-mediatek@lists.infradead.org>; Fri, 18 Dec 2026 21:30:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797658208; x=1798263008; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EAuTJHLBp4dzWwfiTUePZ4rMDHaoWzWYvjfZyv9x4Rs=;
        b=BdbHMAgVkktNJU3JxGZw/jwdzUkPTkeNeiNJIGBEXzSL4hM+4ZXoBUFzNFm5UyLiOF
         L2nVnVfBOjKt2DjtMD+kyk8WzHbDxD5z+4aMQwnBNsCjb7z5YxFQwjQYmjdK2uCKuoQe
         FV4LksW1nYQeFRf4iqbB5l/ebToqh/EyLD7T/eKA+26t0bjH2UC7ecSOHMjvr5S83i6g
         NAtEDM+1vr74O0H174qzzG9MeIiN7K05U05fc1z6BEuG/nUVkaZI53+DhL3Rmw7v90TP
         gTiZq7rPMtSjy0khPkKV6Hs7DKuLQ7cTppCd3f6RGhXiicVuLDiGsvEVr6C/BUtCCvLS
         U/7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797658208; x=1798263008;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EAuTJHLBp4dzWwfiTUePZ4rMDHaoWzWYvjfZyv9x4Rs=;
        b=YJqWraGyjOWvwyr4wcN5CQmuZY5xvFPmRZOO/Jyy+6yVx0FINVLFER14LtoEM2rlX/
         4v7TGx+oJHzrAhZ3olBf5UxwofUYA49RoWKPpyhEYcQ5p7aUbPKPa4Bp9HmFpJ3NuUMW
         E5CHzp22lLONR3ix8/bja5mUNXj79AOTUw7uLPeaOTnUx+exifxLxQEsTz50VO6btmo2
         Q/Bw9S7+GQhHlS+zcWWWzrHm8sciUAPQW5/dwj3IL2rxZrwHARU9okAEbNk1AUeThuW/
         g0U1dRNgwdpursBP45kHf3Z3Z06YnwcsdgDm9wRyb7Lw4FdfPDhrGG9I7ZH5cCrpAg10
         iJqA==
X-Forwarded-Encrypted: i=1; AL+hErEPJNQEKgJWRcgDHyk2gXI94q6xhWy2X4op3zah4rts/MB3EGmbWqH3bbzeLrIuteuWXpUDRuI1xFzdMepwzw==@lists.infradead.org
X-Gm-Message-State: AB4q+uHWyxnEuWL/ifVVIQOqoWDxc/dkUOyNmJyhU0ubynCM1zglGlgs
	XnXN7C/shzXhJZQpz+izaQgpfkbZDHKrclgZ0xn45owuJHfJntd6fhCg
X-Gm-Gg: AZFdTZcz3YzNWl+f3NRgyYvziGIjwXEWg+V0rTYmJqouHkvLro2CTrG0gQmE2JB1UlK
	HQB9Ce1aDSG4vy6/0MmMWvHLZv/28MGrH49uYnEnjoOXKuwW1vOGUoAGerdqx0A0O4XX0L6/UW6
	xu7bYIt/ONXruofl+DCsBhoo+wShBm0+f85RrNYwFgWPnYZ4FJlZ1zVVDfzwk7+AiFxkFxeAoTq
	vjBjJZowhN8S9yvb0aO3CeTPya4s8D+AwH7rbIZ+ie9AH3hwr5j4CJlPMfb3ESG+3berHzrfx57
	E8YQpsi1iGg+YAxyTffuzrzaFYovtMoY6FDFZWH9c/+jiZzath6sApE3w9XWzpmbeMyW0o8oa7N
	y5mVduogcLsiDW+1DL6hWIWZzUn6RXIKFB0EaLvinfcmIw6JRn9AVmJSTeBICxrdQWESvoeqJK5
	QInM1blYt+Zr8jwkZXQLqyeOdR1nuCxUi81GFXBUwp0H9XBQVkNSDnlR+5zz8pqG0k8CNHLG1n4
	iqZF8uN+V7ICvUWQnfywKMV7xa7Iqx5YOM9h4XQ2HuVdnaviLqh32HSSGryhcf4o7zdm1PEYfQT
	NuOCuGLwJybBUMRVaxXI2OTxVl0I6r7mFLFeLLQ8B78nsw==
X-Received: by 2002:a05:6820:1356:b0:71a:e7ba:8aef with SMTP id 006d021491bc7-72ebd12d446mr398410eaf.13.1797658208576;
        Fri, 18 Dec 2026 21:30:08 -0800 (PST)
Received: from [192.168.18.164] ([2600:8804:5716:d800::3b6e])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e5827905fsm817844eaf.0.2026.12.18.21.30.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 21:30:08 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Fri, 18 Dec 2026 23:29:58 -0600
Subject: [PATCH 2/4] wifi: mt76: mt7663s: park the TX worker across suspend
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v1-2-096e614051a9@gmail.com>
References: <20261218-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v1-0-096e614051a9@gmail.com>
In-Reply-To: <20261218-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v1-0-096e614051a9@gmail.com>
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Shayne Chen <shayne.chen@mediatek.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Deren Wu <deren.wu@mediatek.com>, Wang Zhao <wang.zhao@mediatek.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Ryan Brue <ryanbrue.dev@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797658200; l=2062;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=IVZlCbmujJGQqUuAcJaehYMvnLIig3+M9MhUx9M8p3E=;
 b=JttQUdY83oZgcSMvNPEioJyZ3L9x6N2UCRLCJGc8my8opPVdVxc+ky2MyFTEf5Uzzw+oVPc7P
 +42ldA6kbhKAZ8YvIJfSlLkt5iUPuxlvW/z4cD9QucS1Hxd0uzUpZKS
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_213009_395844_AC69D1F4 
X-CRM114-Status: GOOD (  11.95  )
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

During a WoWLAN suspend the TX worker keeps running and takes the chip
back from the firmware. Every MCU command in mt7615_resume() then times
out after 20 s, and the resume hangs. Park the worker across suspend, as
the mt7615 PCIe driver does.

Fixes: a66cbdd6573d ("mt76: mt7615: introduce mt7663s support")
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7615/sdio.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c b/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c
index 51cfd5951cc5..3b40c4be089b 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c
@@ -201,20 +201,21 @@ static int mt7663s_suspend(struct device *dev)
 	struct mt7615_dev *mdev = sdio_get_drvdata(func);
 	int err;
 
+	/* The TX worker would take the chip back from the firmware. */
+	mt76_worker_disable(&mdev->mt76.tx_worker);
+
 	if (!test_bit(MT76_STATE_SUSPEND, &mdev->mphy.state) &&
 	    mt7615_firmware_offload(mdev)) {
-		int err;
-
 		err = mt76_connac_mcu_set_hif_suspend(&mdev->mt76, true, true);
 		if (err < 0)
-			return err;
+			goto restore_tx_worker;
 	}
 
 	sdio_set_host_pm_flags(func, MMC_PM_KEEP_POWER);
 
 	err = mt7615_mcu_set_fw_ctrl(mdev);
 	if (err)
-		return err;
+		goto restore_tx_worker;
 
 	mt76_worker_disable(&mdev->mt76.sdio.txrx_worker);
 	mt76_worker_disable(&mdev->mt76.sdio.status_worker);
@@ -226,6 +227,11 @@ static int mt7663s_suspend(struct device *dev)
 	mt76_tx_status_check(&mdev->mt76, true);
 
 	return 0;
+
+restore_tx_worker:
+	mt76_worker_enable(&mdev->mt76.tx_worker);
+
+	return err;
 }
 
 static int mt7663s_resume(struct device *dev)
@@ -239,6 +245,7 @@ static int mt7663s_resume(struct device *dev)
 	mt76_worker_enable(&mdev->mt76.sdio.net_worker);
 
 	err = mt7615_mcu_set_drv_ctrl(mdev);
+	mt76_worker_enable(&mdev->mt76.tx_worker);
 	if (err)
 		return err;
 

-- 
2.56.1


