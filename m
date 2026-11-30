Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09E72606A31C
	for <linux-mediatek@archiver.kernel.org>; Mon, 30 Nov 2026 07:44:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dMN15hBS;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xMTIrtEV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=1hqrQ1lWmmVtDDUB2ccLNlh0Az4Rx0B+4Q0HE4qAUkI=; b=dMN15hBSpH3pMIGsH6zrqG3LLo
	0fTJ/faveZXjpdLQuvkx4kWkFso4CQlZOLPswbboA/nt3dDLM72yJ1YQAISMxcnHLU+JFBcf8kWbM
	fWSoEzKd7SqILNhGvCGPoZ0Ojy7aXQ15W8vk2qzaIZCgpmybdJ7aG6/W9u0YutQiENny1FtVBvJLU
	4QvwSRaUOpSMM2E0sF+jKMyBTrEf5xYRSvJ35v8+HHEq3Mkjd/wM75uTy+S69dGHq6oZtm3nvBvLB
	XFSM5CwvqXgnX6X7kUx1QUU6yiDIDDzMr8M/9C3Vgp+So0ZlF/VU08z8kD9cIYCwg12FyhO1nqdef
	lgC1xQKg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXw3q-00000003d7t-07xZ;
	Mon, 30 Nov 2026 07:44:31 +0000
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXw3n-00000003d5a-24AL
	for linux-mediatek@lists.infradead.org;
	Mon, 30 Nov 2026 07:44:28 +0000
Received: by mail-pl1-x633.google.com with SMTP id d9443c01a7336-2f03920c477so85532635ad.2
        for <linux-mediatek@lists.infradead.org>; Sun, 29 Nov 2026 23:44:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796024666; x=1796629466; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1hqrQ1lWmmVtDDUB2ccLNlh0Az4Rx0B+4Q0HE4qAUkI=;
        b=xMTIrtEV0x1LLIBNjCgAqHaw5OWZbsSECOA0qE3avZCNMSYSHdXeJkdIA9wwzsDsKs
         EvziPcrJUQS2ABW+XOQBymAW/3OXgBwjRQ0ck1hOOezJNGQKyp6Hl3AE3KFz+fUAQC2v
         6YO3zMq5oXYa1ksz4ZFjWP1WuedqIAdrCWH0Wqmy8G2qMmfIN/s/XO5+m1iPSXL7cowc
         R+QHnPco0nVFfwaxpTd3r1MUOvNvLXE/OU8U1O8jATn3TgDDGHa75xE2P7DRkIAr4NTm
         gXv1wNC9e1fG4uOGzatk7g/31XIwQbFIhzjn1rmHdyBCBDyn7SOCjgBiCy55kLRPxWzI
         A5+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796024666; x=1796629466;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1hqrQ1lWmmVtDDUB2ccLNlh0Az4Rx0B+4Q0HE4qAUkI=;
        b=soTH993ovxwUcJlAvHaZ3WI0brHWu5Kd/SlNU7Bq7gtpV5lrZj8iL7NnNJ/r4IueR0
         NQ8ibXw6UmY+3wFZR3waYsbzmNqQmAoWbJ5E5xwNV+NyNa02R+SBbSKZINt+KvMpvd52
         7Aerrm7k2oThFBHbNXg1yzT1vSEhDr5vQQSWv/BkcDfMk1B92GgI5JMpUrC8STwTz844
         msLlbbF4prR4mXDlGSJCZXdTFCo4Q9CEaHGe47YvSmlki3HORKnhFR06a1bDcwMVNXU2
         AQhAbv8Jqj2kdhfsREd7/la+H0layIpZ6libDiY2rrHvLwJBUv1EH4Bmtg83ddnFefv6
         pYtQ==
X-Forwarded-Encrypted: i=1; AL+hErGtd4lH2RSIEXcq06nMCoTijDB5Na27uzvz1hrLZdbZSTAZuLQWZmnwzU3JsTsCLJ7FDEq3ibb+YE9ozTf93A==@lists.infradead.org
X-Gm-Message-State: APuU4Z9hjhSvDfTqJ/rSksDkz8BNQqOqoSvVyDZTJFex7/kzqe8r9niI
	BRp10UXmgCnChgp7tGkx5mid4KQ8QQ7zgVcSz0dJ2hwRhGCiE+JGbNZA
X-Gm-Gg: AZFdTZf+25p3RNfW5eVAKXekyWCXeVVq9lI8bbqm+IHKPD3M+WWh+uK5q7xHpAnjnhz
	4kV7gD+PZQVy2yK7B++swSePymL0znyPmPp9MRESvQXd8N35csGWVOJdiq6T3XQdHyv2Ig9cUSS
	9ByDbxqxBZy6e30KzzsLoMCF1Scd3Xv18k7L9eGC0yeWfy4+VcTGzzZ6fTeo67DENFFWAH9b+bE
	qkOYDmj5SCAyRnNxDeHPjeuTZJ2me5xKXt6afrYE8noYkz+tiqkHalnHveUOJf1nu48J7OvD+lW
	ANfzy0M91zPPtT/XsPjTiK5fyB51G5E+8oE6w+Af8mwtaWmI/Ao87gtXGtH4VDLBXxuRmzZ6xoE
	YSA3mDNiC7n4ctvX5yr8GB1oJnauJ3mHl1J/u8gRZRP1gUVuoCZvOuTc0abjNnmidAYiFm6oSuH
	PLINwxg4TQLnUToDNyiy/uMhd3d0tDlNAYj1FtIybBetNsDJDHusBotlx+XdtH9fAuNC+eIo6X2
	xqVq+HISuT8XS7c33Ro6Q632W73q/mD2MWdBnFcOPZr3ocqMzXCIBgUYc8WNf/baJlFE/iiFTCO
	YbXmxy6eTIdmg6+MogjFiGXsy/z1qMqgRh0bSEBsCOgQ04/+4qzD+c+A+tMm8XlI4m4UuOZFgCQ
	VHGLzvk+7QLuv5nDD2HYVo2I=
X-Received: by 2002:a17:902:e5c5:b0:2f0:345a:25ab with SMTP id d9443c01a7336-2f03f18dbf9mr345381305ad.59.1796024666226;
        Sun, 29 Nov 2026 23:44:26 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad0:1caa::2db:4c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0dc0ebsm156612585ad.33.2026.11.29.23.44.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 23:44:25 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Lorenzo Bianconi <lorenzo@kernel.org>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	netdev@vger.kernel.org,
	Zhiqi Zhang <zhiqizhangg@gmail.com>
Subject: [PATCH net] net: airoha: deinit PPE on offload setup failures
Date: Mon, 30 Nov 2026 15:44:19 +0800
Message-ID: <20261130074419.98169-1-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_234427_553787_79DD6CC2 
X-CRM114-Status: GOOD (  11.78  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

airoha_ppe_offload_setup() calls the NPU PPE init callback before
waiting for the firmware-side configuration and before initializing flow
stats.

When either later step fails, the error path only drops the NPU
reference. That leaves the PPE side initialized even though setup did
not complete, while the normal teardown path calls ppe_deinit().

Run the PPE deinit callback before dropping the NPU reference on those
failures, matching the successful setup teardown sequence.

Fixes: 105ce7ad57e4 ("net: airoha: npu: Add a NPU callback to initialize flow stats")
Fixes: f3206328bb52 ("net: airoha: Wait for NPU PPE configuration to complete in airoha_ppe_offload_setup()")
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
AI assistance disclosure: I found the bug. Codex modified the code.
I reviewed the change.

Build-tested with ARCH=arm64 allmodconfig object builds.
I did not test on hardware.

 drivers/net/ethernet/airoha/airoha_ppe.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/airoha/airoha_ppe.c b/drivers/net/ethernet/airoha/airoha_ppe.c
index f5369c4576..35754f8d2d 100644
--- a/drivers/net/ethernet/airoha/airoha_ppe.c
+++ b/drivers/net/ethernet/airoha/airoha_ppe.c
@@ -1450,14 +1450,14 @@ static int airoha_ppe_offload_setup(struct airoha_eth *eth)
 	/* Wait for NPU PPE configuration to complete */
 	err = airoha_ppe_wait_for_npu_init(eth);
 	if (err)
-		goto error_npu_put;
+		goto error_ppe_deinit;
 
 	ppe_num_stats_entries = airoha_ppe_get_total_num_stats_entries(ppe);
 	if (ppe_num_stats_entries > 0) {
 		err = npu->ops.ppe_init_stats(npu, ppe->foe_stats_dma,
 					      ppe_num_stats_entries);
 		if (err)
-			goto error_npu_put;
+			goto error_ppe_deinit;
 	}
 
 	airoha_ppe_hw_init(ppe);
@@ -1468,6 +1468,8 @@ static int airoha_ppe_offload_setup(struct airoha_eth *eth)
 
 	return 0;
 
+error_ppe_deinit:
+	npu->ops.ppe_deinit(npu);
 error_npu_put:
 	airoha_npu_put(npu);
 

base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
prerequisite-patch-id: e29c14650c775fee7e7fa5755614582933aa0b48
-- 
2.54.0 (Apple Git-157)


