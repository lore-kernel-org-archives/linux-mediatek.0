Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45D30606A334
	for <linux-mediatek@archiver.kernel.org>; Thu, 24 Dec 2026 18:44:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iamA23q2;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e8qBtt77
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nOL/u3rEtx4tB0XblZLHw14xKgoWzLtWXeewsIErvww=; b=iamA23q2jBlZBF
	I69qg2IQUhvSAsS0U/KeUeVHMzGoerbhH/4rEgNvv5rJ9kmoY5hn2YuO74C5/YDp00A6UHVXogB3d
	tK7NsqyO2KeoDoauHzWD1OqezCWOj/VkUIZP9cRi7hMgHIQi9bjejSS9nvDIk8WbqruE3lWWn01E3
	zaWBsHffMwAGKy8xPeAHrK3pYwF1W5BFPCQ/wa+Poyq5ofWlkOqH3RYQ47qjx4fBzCAXdXipUAoOS
	s9zG8CbHnvhtxnUSWTNfmlci64O0yznNKUZg85RqRl5Qh9yVc+MLf6uAGxZrtnwl+u9ICj1bscQ56
	UEk/bMIY1laFJ1dKs0WQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgnnR-0000000Fd4d-3mnl;
	Thu, 24 Dec 2026 18:44:13 +0000
Received: from mail-oo2-x07.google.com ([2607:f8b0:4864:31::7])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgnn1-0000000FcpV-2KUG
	for linux-mediatek@lists.infradead.org;
	Thu, 24 Dec 2026 18:43:49 +0000
Received: by mail-oo2-x07.google.com with SMTP id 46e09a7af769-866685b832eso407746a34.1
        for <linux-mediatek@lists.infradead.org>; Thu, 24 Dec 2026 10:43:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798137827; x=1798742627; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nOL/u3rEtx4tB0XblZLHw14xKgoWzLtWXeewsIErvww=;
        b=e8qBtt77yjxXX52cIbMTKedNEE15hNL5+zpTdEDmJXSVZhf/ZOo3hpurv6TcxSvMy0
         M+nji2HAOUgDrJfDv8D3+gtFzcOIyedX/pOBXmM3K+kAfw1SXab8b9cRw2hXQH1yyfj9
         scUYhjgpq8WrfX+NChFSrqgrNjjIwT9JhsFauF97LGLyT8TPbZn0/nTaigTOrGY0Cfc2
         E5maEAMbym61BPFOTTEXSRIq60Dl+i80sbXLurjS/EejHF87v38huEShWFyvZ7lC5Q5x
         d9khHbQa+WludzNyIxHmN6dt210IX8bBAuEfJTJRbIRn4CQYWVd2jZqnVjeYP2LjObsz
         p7Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798137827; x=1798742627;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nOL/u3rEtx4tB0XblZLHw14xKgoWzLtWXeewsIErvww=;
        b=MWifWot0XY083OWxwKlCXHHqNk3+/8n1sYwZeijKaLQfIqz7A8SwwgMd0kdV94i2s4
         OkZ4SvXgro5+tqUC949QPRvPPEecYRr0xqw8Jy1YacoP6ri2+zSjEag2oldc4X4EM8IK
         zTlEzcsr9z2WxFcvkGaIDy43UQ1It1quEIM0R5ezv7v/e2rID7WzxvoPTMx7/ttW7Rk6
         Cl1sZizbV/z81tdHNledeJ4GNBtc4XPs0AlhkVJ+1/w1cERY23boYrJZnTk8LVBCIGsb
         Gn1viwK0F/3zboUqk+7hGhguHSuUa03AspykG7rF0krlrOs2urKnAwyGSXCDYzEfCB62
         U4XA==
X-Forwarded-Encrypted: i=1; AL+hErH40nC+c3meQc5ZDDWmcA2uh+/hZVb+ppDTR2ftoY77aTuZ7koQpjoYTr3CRsB9K1i3TKT9Q9OT2W84G4UqVQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uHenZ7MbbAuJyPksC16hz5+c5eoDA1YrUi003AwZboEobn+Qv3Y
	XGALhSWUJDPcKQOE5YtDFf+Zv1e7McTH18Mgs5w3SJ4XeKQtUQMRV/n5
X-Gm-Gg: AZFdTZcrgXB/2qNXcNdbSztehtU90rRmL5I2tPOiXCLIdpzL10NNDTCwqiILplbeFf+
	KtxhdGxG7k4y6fmcnOsH2SDq7GrHS6oUTOEnDZECELbj1iDYKsLB/WfRSgX2or7Jf9cekRsqEB4
	y9ev71IXY2/nPkudZlCZUZB3etVGDu8QUnstcDnzuead2AaNp3Kq39gDBivHtdEEuJSQh81a4Zk
	fYljvZaNsAoonvC/E5+fGty9W5WirebFv9L9xsfkINK2V65TylYRq9FqUzdUSId+78M2ayIKbxu
	zhZBa1b5of/NEq3m6pj9WkdoZFnSvN7w3jdKKpFQv9M6Rg5Fw0RtJWYtdw9ENHEA5aF9rBdsPPg
	9GwaVcX305ODO19MNgsebqGsh/+NKq6+f+iScRGDDyYIIYREdt05dY1Lpz7StLDipdLOUXo0YSs
	fw1JZSFootJftckrG23Ygk+hDn5te1y21ZvfjhGApVn/Hi+RlSOtcuFSOh31OeCG/FlBZaWorc6
	kc5SQI1r2G1RKhLhXTVciqjolQ2WnwMUDS3sixzxIMr7SWj4yrsS0pRRD03FEt9pdY2kk8dZjWj
	wEqT84cF0GerGVTao6UVKgGSHJN2y1+8voUc68ODVQWb4l7sPJhuNCN3
X-Received: by 2002:a05:6830:34aa:b0:862:a53e:6f51 with SMTP id 46e09a7af769-86684022a51mr6341516a34.11.1798137826877;
        Thu, 24 Dec 2026 10:43:46 -0800 (PST)
Received: from [192.168.0.98] ([50.26.120.197])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1bfebcsm17808922a34.12.2026.12.24.10.43.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 10:43:45 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Thu, 24 Dec 2026 12:43:36 -0600
Subject: [PATCH v2 4/4] wifi: mt76: mt7663s: re-enable the stat worker on
 resume
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v2-4-1ee107d895d8@gmail.com>
References: <20261224-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v2-0-1ee107d895d8@gmail.com>
In-Reply-To: <20261224-rbrue-sheldon-upstreaming-mt76-sdio-suspend-v2-0-1ee107d895d8@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798137815; l=1145;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=BpEdetYHG44WZT8XhI9hcCxuLxyiPUyK5QCglLTrCHA=;
 b=XDXpt/S0HkPfoYXVUJnUqRMr9Cs7dyMOILE+syYCGROOtpFyo+pnafS1jwZ+v0PVDr8d8M/Q+
 Qo4zwEp7ANhAOtytzBCp6zMwtKV9/7FlHNiqkQlBQcyh4ND74I2NrNN
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_104347_608695_0A605BE0 
X-CRM114-Status: UNSURE (   8.05  )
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mt7663s_suspend() parks the stat worker, but mt7663s_resume() never
unparks it. After a resume TX status data is no longer processed, and the
next suspend warns in kthread_park(). Unpark it, as mt7921s does.

Fixes: 92184eae1d5a ("wifi: mt76: mt7921s: fix workqueue problem causes STA association fail")
Reviewed-by: Lorenzo Bianconi <lorenzo@kernel.org>
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7615/sdio.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c b/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c
index e5708a66af76..6c60e7415045 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7615/sdio.c
@@ -247,6 +247,7 @@ static int mt7663s_resume(struct device *dev)
 	mt76_worker_enable(&mdev->mt76.sdio.txrx_worker);
 	mt76_worker_enable(&mdev->mt76.sdio.status_worker);
 	mt76_worker_enable(&mdev->mt76.sdio.net_worker);
+	mt76_worker_enable(&mdev->mt76.sdio.stat_worker);
 
 	err = mt7615_mcu_set_drv_ctrl(mdev);
 	mdev->pm.suspended = false;

-- 
2.56.1


