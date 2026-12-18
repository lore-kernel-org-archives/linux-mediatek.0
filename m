Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18122606A337
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 06:53:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UYxiFTR1;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WMP/F80M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=3kCtyNDnBrNg0HSADfcXpSmaJ/u5ZOzs/hooWwHLbqg=; b=UYxiFTR1PKZc6zEbsN46Zu4gxs
	gQXjV3qwxjLBtSRu4X3EuhYpbWo1PHsxV0Ftkcu1w5aVSBNw7E/R5/n/g/NNM5ZdHd2P6Ob6VSQIu
	6T8auH8hcSX2Jgrt+XM+P7QRzGd2pw1ZJzSipMi65aoLpwgTLh7wN/03m3rATdVNKue/FNIqz3n61
	JcajtEUbMFkv6XH8wZv2wkq1AzbKUyl/kQ3c67oVRRF4VJ5PB0VlqFgCEKH5ePudBxLXfQQQqZ3sv
	jaUkHF/gNgeeqNaCtckM937rw4Tcmr6m0cV5E8V1MDMG+JlraEteH61IWV0t0FcAbeUeHwbR18V+M
	1uaQnQlQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRpt-00000001O4i-3DTf;
	Fri, 18 Dec 2026 06:53:01 +0000
Received: from mail-pf1-x42b.google.com ([2607:f8b0:4864:20::42b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRpQ-00000001NvX-0Ubv
	for linux-mediatek@lists.infradead.org;
	Fri, 18 Dec 2026 06:52:34 +0000
Received: by mail-pf1-x42b.google.com with SMTP id d2e1a72fcca58-8b2f59de176so1126856b3a.2
        for <linux-mediatek@lists.infradead.org>; Thu, 17 Dec 2026 22:52:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797576743; x=1798181543; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3kCtyNDnBrNg0HSADfcXpSmaJ/u5ZOzs/hooWwHLbqg=;
        b=WMP/F80M7nLN+yoAdiqrLbOWZnZA4Pryb2INXR24+3gqhcLLNRyuhs7wPROBOAKP0w
         RV2DzD7djh/J84SJWzdXf+GFuga4roGXCg9aJDzugc898+z346ELJ6Vnv+E9oBHhYiKC
         SrGVDGGLocckndHHrfiqJ5AIv6et0qUXbqz89t5g5GLN91IH+xkAPQIuDKYbomKHrR2w
         EcGk7NZ/w/THYp+jeGNFOLQxcnI9OJKtxIWJ+iNBWfnl4YD2mMpsH6yDvgywg6+Ep4E+
         TSz2wD3xGowQxvC1A/ZCEB7QuXbQbIzxRQoqw1+12us3DX+scb2571Co/5bW+r8xRD9E
         ZQTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576743; x=1798181543;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3kCtyNDnBrNg0HSADfcXpSmaJ/u5ZOzs/hooWwHLbqg=;
        b=Oucl863zKZmehaGD5uvAt9X6GjeCb0iqyqYVDfSxKei80Bsbse5F0lcxatedkee67U
         x1CXhFNerZ1gpIKVfM5GepcRSEZqeCey4xtM82x7jBKZHc63qeBCEh43c+xHtGA+3o+A
         jEI1OKUyecc/JWXWuKY1MBOhh64SpxHKWRgdZizPMYkWHj5n97u5gIjkkBARj/2G7+Mc
         no7gJ1rKVhGjQPz+hOHlV/OtJbMBTfaE39XgtvbtrWGkienzph0Ed20bUfY2QEI9GdfA
         5uWrH99WJlIu9VNIvbQlZBYVubtuuttPETo7WF7TZgSRTG6PoLG/DDrTl/jLEfnWUc8V
         H7uQ==
X-Forwarded-Encrypted: i=1; AL+hErHaUgjW5m8U9NkpxIE3t2gsh1vwnOx6MOI0gVAYbtIqoqeaYVzIlmdiMJD4WezXfXamUTym9ztnM2EUeE3I5Q==@lists.infradead.org
X-Gm-Message-State: AB4q+uFj4yueV73xhfxI83NLXeeXkZkWtpdYj7M1HF/btDIloPY77tlg
	/+CLf+Bx4qg3p656HXMjvxxsYR/H8j6hoJR20aEvQhCNrIzGVn3h9+3A
X-Gm-Gg: AZFdTZcVlzk/AwfvftX6tVjINAamVIxq/Wo+YTNHSFJ1v5kB1r0tuMgJSlI7enB7vii
	sKE2TaBjKADB9bm/Nf/A/Pw3uRso6hb37lM1gBRhjqWXf/MLIciDzt5TiclqOuZSRiQ5+PNsM5P
	WIYjGlmnxYJOlFGRc+tu6/x4nEMSSDq1IdqBOfK7+YbNvAzI3oxoBxD3x9lC4AWUyfb4rZgOuii
	jmmJJT2PjETmk4DiUYN72o8aIlWXgWXT36we8W3x321QNO93oEFVUdcLCQiZkxDkUrZ3jd3moKn
	JQvT67lp0JjwG0uZ+OPht7TuPy2wNRl0fPmd0jBtZd8Y0rgJanVOAepRLpjIR9hsZ/0sc1WZoFf
	E3SxUnvMTGtY+96546lPchvtDy2pSNeHyAMJqe7GO+QIoWxbiSw1gzNvc0fKz01cQVQMTN/aBS1
	qFUttgnkA6hrw6+2qE+Pjut0j/azIP7oJV9y2EZR034lxz7dQGARuZDgxMosDtrF6kF8pSSG2eR
	gQsUgEUldrTSMG9pAUP0tbcKXUfNgMNj4YH9WuJNci91kfgCQPc6B11G/I4SrJYWVrehqY+oiQJ
	+okvhK0ekS4zYnNU/rYXBHA6TZXwVZ2w8GXjpdjVOC+gqT4McUaewKQPwoPDBO18NUeOLzZqD37
	URrJI6ZFD0erbDBZ+MeDwQPf9Q5dL2+EbjvcV0sPwKHlFwmIjkd0=
X-Received: by 2002:a17:90b:4a49:b0:3b8:90a5:9005 with SMTP id 98e67ed59e1d1-3b9701cd626mr3793998a91.15.1797576743026;
        Thu, 17 Dec 2026 22:52:23 -0800 (PST)
Received: from localhost.localdomain ([2409:40f0:102e:8543:af9b:e65e:5f52:824c])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c514764sm1275137a91.3.2026.12.17.22.52.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:52:22 -0800 (PST)
From: Torra Sowmya <sowmyatorra@gmail.com>
To: kuba@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Cc: kvalo@kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH] wifi: mt7601u: remove unused trace events
Date: Fri, 18 Dec 2026 12:21:56 +0530
Message-ID: <20261218065156.5637-1-sowmyatorra@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_225233_358563_16B56918 
X-CRM114-Status: UNSURE (   6.99  )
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

Commit c869f77d6abb ("add mt7601u driver") introduced the ee_read
and mt_tx_status trace events, but no callers were added for them.
Remove both events.

With the tested x86-64 configuration and CONFIG_MT7601U=m, size
reports a reduction of 3588 bytes in trace.o: 2228 bytes in text
and 1360 bytes in data.

Fixes: c869f77d6abb ("add mt7601u driver")
Signed-off-by: Torra Sowmya <sowmyatorra@gmail.com>
---
 drivers/net/wireless/mediatek/mt7601u/trace.h | 29 -------------------
 1 file changed, 29 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt7601u/trace.h b/drivers/net/wireless/mediatek/mt7601u/trace.h
index 07696b672161..615f300efc1f 100644
--- a/drivers/net/wireless/mediatek/mt7601u/trace.h
+++ b/drivers/net/wireless/mediatek/mt7601u/trace.h
@@ -123,20 +123,6 @@ TRACE_EVENT(mt_vend_req,
 		  !!__entry->buf, __entry->buflen)
 );
 
-TRACE_EVENT(ee_read,
-	TP_PROTO(struct mt7601u_dev *dev, int offset, u16 val),
-	TP_ARGS(dev, offset, val),
-	TP_STRUCT__entry(
-		DEV_ENTRY
-		__field(int, o) __field(u16, v)
-	),
-	TP_fast_assign(
-		DEV_ASSIGN;
-		__entry->o = offset;
-		__entry->v = val;
-	),
-	TP_printk(DEV_PR_FMT "%04x=%04x", DEV_PR_ARG, __entry->o, __entry->v)
-);
 
 DECLARE_EVENT_CLASS(dev_rf_reg_evt,
 	TP_PROTO(struct mt7601u_dev *dev, u8 bank, u8 reg, u8 val),
@@ -327,21 +313,6 @@ TRACE_EVENT(mt_tx_status_cleaned,
 	TP_printk(DEV_PR_FMT "%d", DEV_PR_ARG, __entry->cleaned)
 );
 
-TRACE_EVENT(mt_tx_status,
-	TP_PROTO(struct mt7601u_dev *dev, u32 stat1, u32 stat2),
-	TP_ARGS(dev, stat1, stat2),
-	TP_STRUCT__entry(
-		DEV_ENTRY
-		__field(u32, stat1)	__field(u32, stat2)
-	),
-	TP_fast_assign(
-		DEV_ASSIGN;
-		__entry->stat1 = stat1;
-		__entry->stat2 = stat2;
-	),
-	TP_printk(DEV_PR_FMT "%08x %08x",
-		  DEV_PR_ARG, __entry->stat1, __entry->stat2)
-);
 
 TRACE_EVENT(mt_rx_dma_aggr,
 	TP_PROTO(struct mt7601u_dev *dev, int cnt, bool paged),
-- 
2.47.3


