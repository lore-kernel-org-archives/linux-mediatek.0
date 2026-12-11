Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9ED4606A31A
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 01:49:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=e0oCH7k6;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YHdHzi+h
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uisGa/0u2oS7CiyDdj+WfgJSWTCViSqKrWNnlOis3R8=; b=e0oCH7k6dP474o
	1F6RxcBbYSkqNjvs3yl4aPB30+tLU9Qvior3b66zSfD6A985tjAfl+8x8yphMzR78ZFGU2GBDfx/r
	lY5aHzvw8fet4ZdeOilcoUCyQW8ZWUbRaiRiP6RPltFbYmVsWwHGx27uLkcu5JQOHgGk+l6rYY2bA
	UP8WynPGUE6xlsPBqUYpc75coqmvE9Qgr+dc8YIw2p0EovvdlaaUEk0a/EgHR9kYrxILLNGfK8z/b
	iUxnNSd4bBwDHxF56yH0frZNjUXoJcNjJDHJRnEPyjDeyyFSgpZjXF2tkfo9leRDVcA6WGfiiGyLB
	7sqomxkqM8Ylz8s8jPpA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpl1-0000000H2Ot-1VpG;
	Fri, 11 Dec 2026 01:49:11 +0000
Received: from mail-dl1-x1233.google.com ([2607:f8b0:4864:20::1233])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpkx-0000000H2K3-1tSZ
	for linux-mediatek@lists.infradead.org;
	Fri, 11 Dec 2026 01:49:08 +0000
Received: by mail-dl1-x1233.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so493081c88.0
        for <linux-mediatek@lists.infradead.org>; Thu, 10 Dec 2026 17:49:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953746; x=1797558546; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uisGa/0u2oS7CiyDdj+WfgJSWTCViSqKrWNnlOis3R8=;
        b=YHdHzi+hblp2qj0qPcmoRMIjEgztmqvtkXFRI1X5uw3qsBd4Z1m7wqEG932AUMxcp8
         Qyuc5H9uOOjpKCyEW6xgdfr9SXUJP5xXkuC8yDbvHhIbeNFip9iCGlldFbmaydJG01Ni
         Fo/5IGhpx9TgssaSZlAQvKPivo1FwyV9RKZR5Cmuk2NBHh/j0f+6BqUq0OdCZUfbDTeP
         0s7XhdXx1ojVoAhVvlh38NCqiZcq4lMOKFIE6PJYYLQcQ4F5ZWbbfz5l0OwSXrxMfzPV
         u8QBRAsy+SgEe42OebCJuy0l3vuef2EBb5SQBNzlQRBR4X96LkXMQ+i0L4Ow4MKp+d/v
         jd/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953746; x=1797558546;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uisGa/0u2oS7CiyDdj+WfgJSWTCViSqKrWNnlOis3R8=;
        b=rFtCOByqd8OyYxNo5E47fCrQPlBaKzAo2lcRHDodXseaiZAXbUZFD41ZyDddg7z+oB
         WpJjrPmnwgPRamBFNj1evdJLx3T4XctS8t6HMfi2vh5f+HvDUlBgjJDJ1WQmA7Ew9YND
         zDsmamiwYFjdgWCyNKrG+rR2RStsmdeCi5wRRVVDi7Om3X9gJ07L7ZDhP2LfgED/75GY
         p7QWRY9NZCEeyGiBlBGvSNm30AyK0hoc3iK5DAWvL2OgWqG/McJMJ0jS6iTFuuk+8Jm4
         ZMNvkDC1GtJGv4JjZfzx0OXfhen+ZIekCprYWc2JCWXa/OV5vakTI/b+DF+1ngt5vjS/
         3Nfg==
X-Forwarded-Encrypted: i=1; AL+hErFVYfjLpyE0Xx0xqSwq+a3jWxP3JH7vr9z0b9I2Be6c9jZmThyW3tE8pOH0bDxxVmM33CA2A1Cma0bet5JQPA==@lists.infradead.org
X-Gm-Message-State: APuU4Z8r098t8BzbEaXtsZKdJogd2JBQuqo6vZhgRTNjnYv3keryfvTz
	YiNaJNx0kIunvgSmDPfyjuakG/A5M0GKTTTWwF4qFQQv+8E7wnr+3aD7
X-Gm-Gg: AZFdTZeyYc5zui1ak6UvAANSkc7qS/xJQiN3KqK1Q3bWyMSS4v0WIkIryrQC3uH0pDA
	n4xY41kMz37k/HTTe8saQ0YmuIEv/NiAvonQLUzG3w8eaxmedqmPuk/mZxBa+Dss2RUBTm89uZn
	WNJCnABUfii9qIjI3ZQbxPh0Qqu7eLB5U5lSmfTtx6PpFxfM0lXT5NmPnjEgAxBoXy+6UWG2sdW
	l6rpF6FO3ZYew1kxJSDkBwrMNk3VXyo9Y5u2oHvlxmJA20j13AZOLyn46uoDZfPVUoni47WPz8y
	f8ylBCngFj7s38JWC25+GdErhEtGs+bfean5MQTmqi/EBvV+RKZ0FOqBkV7QQkXbDzU65KvgHg6
	146HVyyqgA/0MSW5buogHBWg7rgQ3JLibbbQzhJnkw5Z3a0Mlw/n6KHShSbgP0lkqDULy1B+KuC
	02GFhXaNZIT8PJQBrFdbWrWkNc6YdkE05tyRMdDTMKdjAqnPyRmG0hms5tHRHQ7g+bEg95xUKyQ
	3Kz2LWsBXqPdGVzEuHwdvMwyYShOBqJgmP0fpOVD1n9C9R//HFcsBJdhhr45NalUVBQx1E4kL3j
	Gdt33N778A8hObfhrfeSsmAjH2A92ngoIDZR
X-Received: by 2002:a05:701b:420e:20b0:1b5:3819:f8a with SMTP id a92af1059eb24-1b614e2738dmr1142785c88.38.1796953746353;
        Thu, 10 Dec 2026 17:49:06 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c27e80sm393283c88.10.2026.12.10.17.49.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:49:06 -0800 (PST)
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
Subject: [PATCH net 3/3] net: airoha: npu: release PPE statistics mapping on deinit
Date: Thu, 10 Dec 2026 17:48:52 -0800
Message-ID: <20261211014852.2956651-4-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211014852.2956651-1-yyh94306@gmail.com>
References: <20261211014852.2956651-1-yyh94306@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_174907_494549_98BDB534 
X-CRM114-Status: UNSURE (   9.43  )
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

airoha_npu_ppe_stats_setup() maps the NPU PPE flow-statistics region
with devm_ioremap() on npu->dev and stores the pointer in npu->stats,
but airoha_npu_ppe_deinit() never unmaps it. Because the mapping is
tied to npu->dev, tearing down and reprobing Ethernet while the NPU
supplier stays bound leaves the old mapping behind.

In airoha_ppe_deinit(), callers already clear eth->npu and wait for RCU
readers before invoking airoha_npu_ppe_deinit(). Release npu->stats
with devm_iounmap() and clear the pointer at the start of
airoha_npu_ppe_deinit() before mailbox allocation can fail.

Fixes: b81e0f2b58be ("net: airoha: Add FLOW_CLS_STATS callback support")
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 drivers/net/ethernet/airoha/airoha_npu.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/net/ethernet/airoha/airoha_npu.c b/drivers/net/ethernet/airoha/airoha_npu.c
index 2aea420bc..c3dd252b8 100644
--- a/drivers/net/ethernet/airoha/airoha_npu.c
+++ b/drivers/net/ethernet/airoha/airoha_npu.c
@@ -357,6 +357,11 @@ static int airoha_npu_ppe_deinit(struct airoha_npu *npu)
 	struct ppe_mbox_data *ppe_data;
 	int err;
 
+	if (npu->stats) {
+		devm_iounmap(npu->dev, npu->stats);
+		npu->stats = NULL;
+	}
+
 	ppe_data = kzalloc_obj(*ppe_data);
 	if (!ppe_data)
 		return -ENOMEM;
-- 
2.43.0


