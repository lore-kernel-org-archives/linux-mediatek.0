Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27B03606A31D
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 01:49:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pHLldEbe;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dG4c2F10
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cY4n4F738KdsULewPqnVPAK9KxMu3EjAqNjZDfk5urY=; b=pHLldEbezpuRaI
	NOnj0mL2DgNitzywj5nNwocAaep9wKbNXJ+q9sg2SmnIL2PbnYfFPp4jeU9k+6MMsJ36nvacHqZR0
	AZwhoX7KAWI8F1q55yFv4yfZ7Jtom898MD6Ja1EowCdStL+RcWjX8o7GeBWMV4HJPIqeAmB0DwK3K
	SI3MUQ3Yy/oAd8RxbapuBzAaqAWJ1cjK99EbH/to3/TfVkQDtJdmhZhL6VU0ayqzT7bcKvODUVlec
	w79CmRHwUosoBWNqbtR1MEesy3t1fUfwqLMlNKkXhPo1GQ76swIe3ZWpbN1kSrT0DReyjepCVHwGE
	BPtue/hRsPWDzTqxQeaw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpkx-0000000H2L5-3YGD;
	Fri, 11 Dec 2026 01:49:07 +0000
Received: from mail-dl1-x122c.google.com ([2607:f8b0:4864:20::122c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpkr-0000000H2Fh-2HZi
	for linux-mediatek@lists.infradead.org;
	Fri, 11 Dec 2026 01:49:02 +0000
Received: by mail-dl1-x122c.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so1010515c88.1
        for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 17:49:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953741; x=1797558541; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cY4n4F738KdsULewPqnVPAK9KxMu3EjAqNjZDfk5urY=;
        b=dG4c2F10hcMnZVo3OGiy0Vbg7vsRWrU2RRmCKyyK3UTqIWzheke86r6Fwfp8ZXoxnR
         MY4PTv37S+B1FSvZCug58IW1LgLctkzp4dO3S9JfXim2ggtsjNftxzTXYagh0bQCP/Zl
         ODYQQzmvUx0AHNfq+fViwFCBeg9ItRkYRjzDoBa7MgxZskDBRvANqYGQbf3eZpR9LX8p
         e5BUlPf1aHvMV5mpshZBs7gzbhK0zjmeQqrJ8emdRonkpVjIK62MKFmnuFO1m3H7aphy
         lk6jhfX4Hmv56b1Sfu2X4LDfqIeBAFOWMoUuv07NPk2Hm4o/k5oeTD+hcA1Gj/3I+2hO
         tGZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953741; x=1797558541;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cY4n4F738KdsULewPqnVPAK9KxMu3EjAqNjZDfk5urY=;
        b=C/UKGvxIQQ4TuSzHVW9RoR5uCqDKB+fUKM+pLGZ8wkuLI6U2yWWs/Yk+rD/zPPiV69
         FVRSYPxbpEqlxq8CItNis7ce55iTg16R7h+XQqHOeEMPllzSHw1hXflvqnx7Hv/xIiiY
         EXpImFgMpyrjaY+uDJOfiiotc+tV/kxoLKqzIwRaE5LNXPLIuahJ8kmKsGMJ0+wckB3H
         u3Sy4kGAX4EPSaDVqHmAAnSox4rMvoAGiS2jheKq18eFSpAXGD/AdhUDjpvv9aWV9QFR
         s0oKUxTecv9BbkK4otEzq7mtztdMy/YoMGW2POvk2YD+h68AByomw2uiYhte9rA2JW45
         Xi/w==
X-Forwarded-Encrypted: i=1; AL+hErE2aR1DK0LFuQtAHHTRkSQqiwWIbJH6wGHEDhuXoFkNSRQIMTO0PvPQ+Ztaic0tmOLjCPi3TLWuzVTNw3eVrg==@lists.infradead.org
X-Gm-Message-State: APuU4Z+Zl4+KuNU7dSLgHeEwlovFkKtt05wvn055/HWPL3z5GWWTgH7x
	NHvpB1BOEFif66rbu9y6B3QC04ZhwO0zM4Ywef6/O++4h+ePlvUYhTCB
X-Gm-Gg: AZFdTZfhitemNlYJjbUyAH/xr0izvrwYjhWo3F7rDy/ZXDczvWpgdWIUmfNCA3CIYgr
	s3QWmGH9IU3SiJUpwXBE2lgmNl/CfMLUyfTRpiCw+R9DKh3bS+aizGmKLA+Q4qddbauxHq5Bhe5
	tkG6E00KB8sfHpuC7HHPCCf7fgPrIeWMAek2/VNsgzqCMAVoMP1GFU0y6BSD2K8raQiNX83rtLD
	Q1xwPY5NejxMsCOHJiO5YsjL+ffM6RESuitl2GSMdQkXt8+sdQbf2FNUJGcRsU1grW9EHwUxYuA
	1sNNudaNBhLmwLr+OdtcAXR6bSOlkWelM0TEyfjiVI0yf7uyZ9ly68H+7LB/NC1uQT1Qdv7taMF
	/NULKgQtV9TRkuklAsA3hcEdKULh7USdxnpD0rN30bebEjMbHrhKv3t9itrQBJGVa+/cQNmiv7b
	53NKM8w6K0UYn6K6zvVBAE03mbL12ULU94pvxFgACxuRHRJrzApnZNoSvKSidoHyu2x2ieF09yT
	2DgBPD3FLKKPACCLlu9brsdUGyzUNq2tdDpvl2bd3hQSh7OyV6mIDFFGaedB7O7pMb3R6/bnHpQ
	PaIbqEzcqBaNx4/0KnY3s9KedzkliZ4CSGhc
X-Received: by 2002:a05:7023:e52:10b0:137:5b9d:cf87 with SMTP id a92af1059eb24-1b614c19e38mr1114536c88.0.1796953740535;
        Thu, 10 Dec 2026 17:49:00 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c27e80sm393283c88.10.2026.12.10.17.48.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:49:00 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Lorenzo Bianconi <lorenzo@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	netdev@vger.kernel.org
Subject: [PATCH net 1/3] net: airoha: npu: acknowledge only the requested WLAN RX IRQ
Date: Thu, 10 Dec 2026 17:48:50 -0800
Message-ID: <20261211014852.2956651-2-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211014852.2956651-1-yyh94306@gmail.com>
References: <20261211014852.2956651-1-yyh94306@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_174901_586389_3651E1C7 
X-CRM114-Status: UNSURE (   9.25  )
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

REG_IRQ_STATUS holds pending status bits for both WLAN RX rings, and
the mt76 IRQ handler writes the value returned by
airoha_npu_wlan_irq_status_get() directly back to this write-one-to-clear
register. Returning the unmasked register allows one RX ring handler to
clear the other ring's pending interrupt bit.

Mask the returned status with NPU_IRQ_RX_MASK(q) so each handler only
acknowledges its own ring.

Fixes: 03b7ca3ee5e1 ("net: airoha: npu: Add wlan irq management callbacks")
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 drivers/net/ethernet/airoha/airoha_npu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/airoha/airoha_npu.c b/drivers/net/ethernet/airoha/airoha_npu.c
index edec6b111..41e3d0d19 100644
--- a/drivers/net/ethernet/airoha/airoha_npu.c
+++ b/drivers/net/ethernet/airoha/airoha_npu.c
@@ -586,7 +586,7 @@ static u32 airoha_npu_wlan_irq_status_get(struct airoha_npu *npu, int q)
 	u32 val;
 
 	regmap_read(npu->regmap, REG_IRQ_STATUS, &val);
-	return val;
+	return val & NPU_IRQ_RX_MASK(q);
 }
 
 static void airoha_npu_wlan_irq_enable(struct airoha_npu *npu, int q)
-- 
2.43.0


