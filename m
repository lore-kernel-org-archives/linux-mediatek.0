Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB2F6606A31D
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 12:51:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l34NgU1+;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=atNBbHgL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/3LpeF+8lUQ/W9CJ7wLkr5XlRSGW5/haval7NXNg84c=; b=l34NgU1+tNt4qr
	rwMEed8SjusgVkrbYVVJ/9QbhhJO40j6sJBpqVFXnkBqprbrMStUf5RudsZDaFgaf1/bNjPnC0J37
	N2OrY5I4Bh0IFX3NitOQgl3ER3j7ISlB7mS352T/P8tV53GBQ31Edo6P8+7CLHfYHvSkCWRZToYAQ
	MJWQOvC3n+6uPzhaYwiTbUKdmF7nkGGdbO+JCWB+mwKfrC4ALAZ0iiCY1MK9LDGotrVfkncelE7gZ
	uKKwH2PaZVGCvZ9/A3rLzJnkKW26BVBjRv0FoArf6KYhNhwnyZCFuL581wKUKU0aDtaYkFfJ+80qP
	5EnuGH4W8jqV4Idr7FFg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYBN-00000005h7R-2dLY;
	Mon, 07 Dec 2026 12:51:05 +0000
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYBK-00000005h5G-2jL1
	for linux-mediatek@lists.infradead.org;
	Mon, 07 Dec 2026 12:51:04 +0000
Received: by mail-pl1-x62c.google.com with SMTP id d9443c01a7336-2f01f296937so24186155ad.3
        for <linux-mediatek@lists.infradead.org>; Mon, 07 Dec 2026 04:51:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796647860; x=1797252660; darn=lists.infradead.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/3LpeF+8lUQ/W9CJ7wLkr5XlRSGW5/haval7NXNg84c=;
        b=atNBbHgLji5lbDOYClQIgOxO+avfS1IPKZSv2FVAGsIU6pLz/7GrekOAy7wedWGC0z
         YUFBUr32FAcx7dvamCcnHPqOPV5q82fcEdOGhKbZbBTu42FQgNwjD9pz6cwdxMQCiBEz
         x/70wor4SYLW6QQ6DLYoBoDA4R1Fom4gPSVsn+2zO663bqTggDPk/Klk/TZSgGSWSUIU
         rDI2rIRQa5Qa2qCnYKvDu6hMnvnwjuLi2YFvMaB2pQb9Ly6LQpuJdZ3EKHx85orFAPWe
         MoyDGZFhzDacpT5yb3lclfhs7NUs1rOsLHnQBmqZg5LxRt9O1ZV23P+NAylLiW5s+muU
         72sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647860; x=1797252660;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/3LpeF+8lUQ/W9CJ7wLkr5XlRSGW5/haval7NXNg84c=;
        b=G0Q84V5EbtJ0eOVLNwJ02jnZyzvvywR7oKo1w7gya3jS03Y1FjEvryYLnKs60OYuvI
         m3ORVtNa4FFyPLF3ru1jhD5ZvdmDLKON7qc6Q+ntGHFSdEUdgj7BRniZhTWNWNGEH64Q
         vYXiG+BgiWSLD/MRuUE4ozF4aNQJYqAdw5gJuimics5OIzs2SbxhcXARO1R9k5x3c+AF
         6u+l+fWXDCSjBUXXR1mb+0khW7WZg852vqSyHJywzl9EOfWYngv3ACn3hnS366yQbU+3
         x2lGZxHtuEnRGD5aNLPErxEczzqEvUeaoMDNihptcIHMyACMJvcGOUCge9erifzafb4f
         DjPw==
X-Forwarded-Encrypted: i=1; AL+hErE0Mhy0WjuN2ZBKoieZWlke0zRrna7MrSN2OzvQuP7SB/QX7CrMdo39J3iX/HHU9BQHxDzZybc/kE4KT8H1GQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uHCJ+Pe9gotiGrgeZPNmD0afcTHz3BIGq831Xnwh3q+gqngb7m2
	2astqzRnhb5G8EN27uWGl3/yV0xo5/22LiIQ07bbei1IzJ/osM96ifjr7ye6LzZG
X-Gm-Gg: AZFdTZeNhS9aXCEalTs0glvNpykcLATWzmNwNq054w2a7VcMkA3KPSYjMBUxRF5/BLP
	Pn1dFG/JzvklrboRGBwsrHY1NIeXOEYVw4lJu8gKKPAlLdCC1CSnGhACZmCUW4ZJuka+wiDpt5y
	mNqHXQgy46dZc5JKlkE/bVtWJgil2D0rECAQsqNYEQTDWTDjGNRUSqGa5Wk4lcrK5B8qJd0IzIu
	pSP4kAzyQ6FtK5m5r5chhn24hv6bvU+UtZzcaxDCkj0BlH1NI+BbjRoItLHeKF1cc+LTsb2wSAM
	FfwPTwnlIYfFTSN2ouEBDRAOnWyv9RWBwTZxE+uoYRJePcE1fNxGWID/lK5IoG7SLqNEZl9QYj8
	M3F1GbfmYfkqepvtCq9wRjZQ39gv/L5cpqRFw+H0gkSZ1PX25hYIj+I90WJ+Hh+umhI1Z/M8lhU
	QelUgrv5oqw/uHt5JZ7YlMnBkBSwRNx5ovEwCbs9a90nwMUBo8cG2IGOjr5PoNT5HYzziFD1Pmg
	A6+iM3lMm4OBUCInjt6RYPyqlMaxjGW+y558QjcLjvQbaEQ/9grHnByryu6aYOZa6G7fitwXes1
	51AhwY9IvRxLdJWLs+dCIeWRW5KmooFoYDuwu0X4Aem+7ziTVKmOtCD1gKBjpxxn3itFOJogVpu
	XddwpSU9hRAI=
X-Received: by 2002:a17:902:dac5:b0:2e9:5772:9ab2 with SMTP id d9443c01a7336-2f1ba1a20e7mr106067975ad.41.1796647860446;
        Mon, 07 Dec 2026 04:51:00 -0800 (PST)
Received: from [192.168.67.146] (59-127-145-64.hinet-ip.hinet.net. [59.127.145.64])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784e065sm49748345ad.7.2026.12.07.04.50.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:51:00 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 0/2] wifi: mt76: add some npu missing fixes
From: Zhi-Jun You <hujy652@gmail.com>
To: Lorenzo Bianconi <lorenzo@kernel.org>
Cc: Felix Fietkau <nbd@nbd.name>, Ryder Lee <ryder.lee@mediatek.com>, 
 Shayne Chen <shayne.chen@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 linux-wireless@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org
In-Reply-To: <20261122-mt76-npu-fixes-v1-0-8d8876b91970@kernel.org>
References: <20261122-mt76-npu-fixes-v1-0-8d8876b91970@kernel.org>
Date: Mon, 07 Dec 2026 20:50:51 +0800
Message-Id: <179664785155.6852.589775800157553339.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796647859; l=557;
 i=hujy652@gmail.com; s=20261123; h=from:subject:message-id;
 bh=A/DcHeO5ULDpPSea5WFu9yWUWuEAn3idBeyLfmaU3QQ=;
 b=3xLEkJPZhmRHbzF/smB1O43YFKpscJeyUf/lHkiVP6WdkEL7ZTfBiuTdnMSE6ulBnCrIMCrwu
 GVucB0rmVLaDVKxwIK7BA7viceY2oOSHbtaCH0PLaYNiabTIWweuhc6
X-Developer-Key: i=hujy652@gmail.com; a=ed25519;
 pk=MXiVj6rTyQLjK+RN0A0WiriSkqHj/WJPKnbDVaSWdgU=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_045103_035599_069F93A2 
X-CRM114-Status: UNSURE (   6.88  )
X-CRM114-Notice: Please train this message.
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

> Hold queue spinlock during mt76 npu napi callback.
> Do not run mt76_npu_queue_cleanup() for not allocated queues.
> 
> ---
> Lorenzo Bianconi (2):
>       wifi: mt76: npu: acquire queue lock running npu napi
>       wifi: mt76: npu: do not run mt76_npu_queue_cleanup() for not allocated queues
> 
>  drivers/net/wireless/mediatek/mt76/npu.c | 45 ++++++++++++++++++++++++--------
>  1 file changed, 34 insertions(+), 11 deletions(-)
> ---

For the series:

Tested-by: Zhi-Jun You <hujy652@gmail.com>

-- 
Zhi-Jun You <hujy652@gmail.com>

