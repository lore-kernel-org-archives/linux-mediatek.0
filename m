Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2510606A32D
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 01:49:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2RFlKnyT;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P2B9ZH5z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Ml4xcXEM7M1VpXHR4DlNvQvCsLPsxD6qLmec727ZpQo=; b=2RFlKnyTbxQIvHpYMhkGeX9UJy
	Ykxqler61/9l4wPA79tS6bujyDOgtfsbtRP2ABwBuKDyTnm/fSglHVD4fG0r9/dhD36SAj5NmwIha
	jPlGaO9L3tyx5B6wbySe4ayaafQ8lY1Wqv5OYUzpXW7v7uZZTPRt+6JbBUrDhoJUHnqUiXO1uYrcn
	d4uwKgeCVxjFkvZNQkumaOkVpnb3l80GqW+5Tl6WX/8zMFEeSKNO4qglKmj6JMd7/39Y0LMxUiA+P
	dwb1+c8PgrrpyVEsmcN7qFICzYAGVArNr98/IysVbEGgCi5cpIidYJAipws/atwz5xKVXKgqfmujj
	Ck14/2iQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbplO-0000000H2es-2xzE;
	Fri, 11 Dec 2026 01:49:34 +0000
Received: from mail-dl1-x1235.google.com ([2607:f8b0:4864:20::1235])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbplM-0000000H2db-34qq
	for linux-mediatek@lists.infradead.org;
	Fri, 11 Dec 2026 01:49:33 +0000
Received: by mail-dl1-x1235.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so519618c88.0
        for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 17:49:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953772; x=1797558572; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ml4xcXEM7M1VpXHR4DlNvQvCsLPsxD6qLmec727ZpQo=;
        b=P2B9ZH5z1/Gw+nbZwQ48kKA1pKipmr+6EB29InM6fLsz+qwyw32dcTDnLiEvaEJ1YF
         kQ46Y79YXJQJfoV6jEvtXrYqOQrJxQceXdEajECkBqDiPjE9DRHN8xOz0r1iN7Wff61A
         OxUNkzvubYkWRw5uEa/PMCUhc3XplnBCzW0RAVnPT6SWAgzhuMuPYPJ38riqeo2eEcSB
         LPyK1nLWje00JF3Up+MjqxSMNmMDTxh90U10kbk6YNVzSxkahksUyIdS/iWFE/v+ilLL
         LXISlXesuZIgegDbtZKwRc1nRgaN2rz7p66SHWgoOGmVSgvyc+0ebTrXk58TXvMfa7Ml
         +qJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953772; x=1797558572;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ml4xcXEM7M1VpXHR4DlNvQvCsLPsxD6qLmec727ZpQo=;
        b=bEtHWTWiynfBDLazqC6O6S1e2mp8wLDZ1sSP/H1pzOImeZKaqmze4kRLftQlowNgp+
         omgwR5Jt8RqZvP0mblOsqBZEXBwpDdBRsuPFetDZw4gJqm/KnzlFJG4RTUTAs18x7PLD
         IvyW9VLpoI5q/Jxiu9dHKtLIJBHI/SC5g2jQsiT4yx/7x5+h8w7ki9gH2+lNJzn/DzwZ
         52zn73K+xeEtzUOdhntbbjycgWhFHvkNMECtG1iTSKh3FZogEIno3ukP8weVwWoRPAI0
         dlGIWQhQKSn1TLbVlr/ku3K9rBJVoE7v50mVOA14IwVCHRpVKKECZFcgb1fXW3DDPlDL
         qzGg==
X-Forwarded-Encrypted: i=1; AL+hErGzRzxoDgGHQQKx18oeDzRrEJDds1/NRBGtbTLUWLPeQNW1P3oxG1SxON8C7g00i54D8QqilJVSTjinp4fLnQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uHgAO3YUzr9mWZuOpQjeWmxHs+4O1n47pNsONoAqERXa62w7q22
	MPfY/D96ZmfaSMDvwAHu9GtPR25w1/LK9yFwSwrKf0Z23fprDllD4uq0
X-Gm-Gg: AZFdTZdyrKoAE80eINsCb5efOVs4BdBymgX6mhL4va4H8JLbcpOF/J2Q5mtR1vh+Nyw
	VwBq6kx12RwkLJJM7CjzH+GcgFG4J10p1P6aTNPkVceqm0qb3799F+Wk789PUU3Md6mA2tN7OBa
	8e5lERRphP3GqFPXo48Mx1f4FiAWMzEmtOGRHXePwA196FXC5oyjARL8RwUUseQkylhyMPaHFFQ
	OhlqZzGPRJr9Nki636V9NAFLHi6YiyEHbKIkMXnDCpGd7L7XkU75Dg/SpFWQFucEJI0ggs3+MGM
	mvBHa/mEbOeN0wyGSEVoFDnfEDqlZMeguqtPn4Fw0OdmXwDj4AvGaSYKEw3A6vBHUyYy+R1s+En
	bSZR9JjkPL/rVJmx1AJQohrOW6tnjPn/cfKuLGck4MU//V7EBfS8Sj9k9Ek785FdZcZKG2878/I
	qKaSCF4RX7X1vf32IaF+TQwG7avjfUTRKOYQ5ezqV7jCkO81zwlDY5tm4SvGek8UZURrfmjuo3R
	o+tgMKQ+1iFCISnH8CmOq1fZr49WPLM/+/RMFV9Wx1TuGCFLTTOjLoKXDHO0fCu9i7UjbY2kOFD
	ode0MC7zN96cSFdJxpRjdP/liOp2o+M6aPu7
X-Received: by 2002:a05:7300:ec01:b0:373:5561:8d06 with SMTP id 5a478bee46e88-389e36af0c8mr1180385eec.37.1796953771888;
        Thu, 10 Dec 2026 17:49:31 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77968e2sm430341eec.16.2026.12.10.17.49.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:49:31 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH wireless] wifi: mt76: dma: avoid reclaiming unread TX descriptors on reg error
Date: Thu, 10 Dec 2026 17:49:26 -0800
Message-ID: <20261211014926.2957850-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_174932_769873_8AA5C478 
X-CRM114-Status: UNSURE (   8.68  )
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

In mt76_dma_tx_cleanup(), passing -1 as the fallback to
mt76_dma_read_dma_idx() when flush is false collides with the flush
sentinel (-1). When a hardware DMA index read returns an out-of-range
value (such as ~0U on bus/AER or NPU regmap read error), the cleanup
loop treats every queued descriptor as completed and reclaims live
in-flight TX frames.

Pass q->tail as the non-flush fallback at both mt76_dma_read_dma_idx()
call sites, matching the RX path in dma.c.

Fixes: 915672c5ae32 ("wifi: mt76: mt7921: Add PCIe AER handler support to prevent system crash")
Cc: stable@vger.kernel.org
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/dma.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/mediatek/mt76/dma.c b/drivers/net/wireless/mediatek/mt76/dma.c
index f5203f3..67135c3 100644
--- a/drivers/net/wireless/mediatek/mt76/dma.c
+++ b/drivers/net/wireless/mediatek/mt76/dma.c
@@ -432,7 +432,7 @@ mt76_dma_tx_cleanup(struct mt76_dev *dev, struct mt76_queue *q, bool flush)
 	if (flush)
 		last = -1;
 	else
-		last = mt76_dma_read_dma_idx(q, -1);
+		last = mt76_dma_read_dma_idx(q, q->tail);
 
 	while (q->queued > 0 && q->tail != last) {
 		mt76_dma_tx_cleanup_idx(dev, q, q->tail, &entry);
@@ -445,7 +445,7 @@ mt76_dma_tx_cleanup(struct mt76_dev *dev, struct mt76_queue *q, bool flush)
 		}
 
 		if (!flush && q->tail == last)
-			last = mt76_dma_read_dma_idx(q, -1);
+			last = mt76_dma_read_dma_idx(q, q->tail);
 	}
 	spin_unlock_bh(&q->cleanup_lock);
 
-- 
2.43.0


