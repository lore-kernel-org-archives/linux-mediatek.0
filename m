Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1521F606A688
	for <linux-mediatek@archiver.kernel.org>; Sat,  2 Jan 2027 10:14:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ltqdyCOD;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=hjFAJk94
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Date:Subject:Cc:To:From:Message-ID:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=OqBWkf/Er0Tt0Tt1uUv3WD8aXRcS6+0vq4kLr7f7kAg=; b=ltqdyCOD32v57MdV3OJgzsCd50
	wN1dnncDONvKqpbuXmvw2lTWRYHNMiUnvBKzHwerWHcMEx3xFYkgv6E2784WjbEvH1jazFpQXsrLq
	Wnl5rM1KGrovKg/PCQS6viZC/kg8hIKknUYs0U1vzo8mwYIarBgIZ2oUWneMi1Px2zUh1K9iqMAE/
	D8I3b7xSjl9F25oR0SHOVW0XaHnyAWl9rpxCIBAc9GLqhzQfaYvco05gYM6gSM1Z6Yg+kvDQDeQUt
	wqlFLPOZT1tYvzRIJBOdQUanuqf+Gs9+q/hH+848sqizHVMABW73+IJFK4hB3XKprkYusKrzbffnQ
	SPc3H48g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjw7g-00000002M76-3L0G;
	Sat, 02 Jan 2027 10:14:04 +0000
Received: from out203-205-221-250.mail.qq.com ([203.205.221.250])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjw7d-00000002M6W-1Zyw;
	Sat, 02 Jan 2027 10:14:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798884832; bh=OqBWkf/Er0Tt0Tt1uUv3WD8aXRcS6+0vq4kLr7f7kAg=;
	h=From:To:Cc:Subject:Date;
	b=hjFAJk94lURsSEXnIivdkU9e3Q2Gy7qiHjpnZkd+Ju5uqvqCeJz+S7g6xwKxviX64
	 gfwlsA17OL0nGL5aun0QkKVukkM3O5TfJj1mpXFNp+9aQzuqI8VjuVKJdwC/VgK0yk
	 60Xc5b4VJkAcl4TmsWErgU5uGgHGbQIvAaROZ1VQ=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id 36DBA057; Sat, 02 Jan 2027 18:13:45 +0800
X-QQ-mid: xmsmtpt1798884825tzj8cio16
Message-ID: <tencent_B967DC0D74D72B1C8598E1B1D0725BF84E09@qq.com>
X-QQ-XMAILINFO: NnYhxYSyuBnLmyMCnm3AfQbTDMAGRVnilrKvEe+TLBwvifDUjEgaUzoSxkeme/
	 T9VglOCUH9Ru7EjHh13/DVEy5H34rtDmIHe7UEcf2UccH66sWM9Tqq2PDZwQW/f32BvWCM2a2/7t
	 Z2lbOOBKRZn5hPla13TiNT9tkzjwXrO/AsUrOziuStuuL1qsIGjeKQ+wnQBjCFqPexFqDlisUD+6
	 JLhsVkFGntBbnZHwCGojUgufS2hNfVSSEQVPCmu/8tJ42ENtMKvcbaL6gAi5ZhSdndsfLRUfTUlH
	 lXhBX7fQvL2RYfWdrKbQw9afzVy3iz4+2ZLiITaGZNXrdFcnVNjAPm2rpwW0n4raakdMSzhA7Km5
	 DjJ9QT6Qi3+gGene8TqHgt/Su8+Obr2s5U1kqiFAjYFncTTnYMRFV/qjLVCVVKq4ylvgb+eOdsl9
	 qYl9FLZthP8L2sNSE707zZ7Sa70usnnmf2LiehEop/g443TnnSTkY0Pu3Ex1ZAx9g3bWt+s4eT+M
	 K96alzI9ypzqhlfld1kK/AhGZjiDK3v1hAdIRrOoksA4xebcpPCqt4KKTstLiHJqTueyqFfiYhtr
	 5eRv21ASB1IPOfad8XlgSkk1mmQgJeOwl1ueumg0NwRnOBEX/GjYjh+lKiQod1wmjpaDQM8miWtq
	 hB1D9IkF6eI0TvFtwEZN0nSmYiWvSRib/EmSC2ueJz2EcrF1OnMxPVSjho7/AYR/97C01oz6Cg14
	 KvulLcLTJoJiB2VF/sggvRuOB2+U6S8UwDfn9TjwB1X22WEIxnQrtwjnxQ0O0LVRZSTj0EenTHvG
	 XT3tPBPsJI3TXlwAciyxta/9ybKcXBEJL2ogj42EM2kJYsCpoxgO5OOTZ30uWfvrInSQg7toRNgT
	 vxZF5wINtUsKKVKljgxYQvQg1kwxq7ztc44fQ9oyTnmPQRkwdJbeamRKdlfoW++9ST+gqOXsYv8Y
	 Vk01HIdCUq0q9ExhVYHAHcytncs2EdcBPRhHp9Fq8Xsi/nWLaoIhXEZAnXkkpQupCdeuHPBb5Lzn
	 81q9E9EbIbsw7qO8IxBuDTTPDK/+/Hs5/1pdP4Pk1SXIdJdLGtYaSq7FwKKDLlVwozxDujsA==
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
X-QQ-USESPAMBG: true
From: Jingyi Sun <1045704958@qq.com>
To: Chaotian Jing <chaotian.jing@mediatek.com>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Thorsten Blum <thorsten.blum@toblux.com>,
	linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Jingyi Sun <1045704958@qq.com>
Subject: [PATCH] mmc: mtk-sd: use min_t(u64, ...) when setting timeouts
Date: Sat,  2 Jan 2027 18:13:25 +0800
X-OQ-MSGID: <20270102101325.31189-1-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_021401_753001_4A1EB087 
X-CRM114-Status: UNSURE (   9.66  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

msdc_timeout_cal() returns a u64 timeout value. Commit e634d9873bb1
("mmc: mtk-sd: Improve data type in msdc_timeout_cal()") replaced the
64-bit comparisons `(u32)(timeout > 255 ? 255 : timeout)` and
`(u32)(timeout > 8191 ? 8191 : timeout)` with `min_t(u32, timeout, 255)`
and `min_t(u32, timeout, 8191)`.

Because min_t(u32, ...) casts both operands to u32 before comparing, any
u64 timeout exceeding U32_MAX has its upper 32 bits silently truncated
prior to clamping, which can wrap a large timeout into a small value (or
zero) instead of saturating at 255 or 8191.

Use min_t(u64, ...) so the comparison is performed in 64-bit width before
passing the bounded value to sdr_set_field().

Fixes: e634d9873bb1 ("mmc: mtk-sd: Improve data type in msdc_timeout_cal()")
Cc: stable@vger.kernel.org
Signed-off-by: Jingyi Sun <1045704958@qq.com>
---
 drivers/mmc/host/mtk-sd.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/mmc/host/mtk-sd.c b/drivers/mmc/host/mtk-sd.c
index c9c636755388..a8eece861ff0 100644
--- a/drivers/mmc/host/mtk-sd.c
+++ b/drivers/mmc/host/mtk-sd.c
@@ -930,7 +930,7 @@ static void msdc_set_timeout(struct msdc_host *host, u64 ns, u64 clks)
 
 	timeout = msdc_timeout_cal(host, ns, clks);
 	sdr_set_field(host->base + SDC_CFG, SDC_CFG_DTOC,
-		      min_t(u32, timeout, 255));
+		      min_t(u64, timeout, 255));
 }
 
 static void msdc_set_busy_timeout(struct msdc_host *host, u64 ns, u64 clks)
@@ -939,7 +939,7 @@ static void msdc_set_busy_timeout(struct msdc_host *host, u64 ns, u64 clks)
 
 	timeout = msdc_timeout_cal(host, ns, clks);
 	sdr_set_field(host->base + SDC_CFG, SDC_CFG_WRDTOC,
-		      min_t(u32, timeout, 8191));
+		      min_t(u64, timeout, 8191));
 }
 
 static void msdc_gate_clock(struct msdc_host *host)
-- 
2.43.0


