Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE2DE606A31D
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 03:18:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oXXbcuqJ;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g+w11SMU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=zf6edHXZ2p3YubPsCA8l79JGi+vJV3ODL0JbnpwvaQo=; b=oXXbcuqJBEfHYndQJm4QBuOUrv
	2yXKasXZOhvZUuPvS107RudsBwGoHoE6IF4tGWL57d3BGznHWJQSqnd1842dUq74xtYEbxhI2Oe/u
	MVrb66ItTqINEnuqDHf10MsXsvLQHeF72FGIDvjPId1glJvYlA02floE+xAV+bwdpq2aZ7l3Ulx6q
	8VA0W22sZF2BZo8SU4wiJBJUFEWKxwxx+jXzEnfLxoPzH52ja2anqWw/4J8U1HtZ7i7DhQ16UERT9
	mbd4Yx4ebqP4uxF//SXl6vu3hhM7C6pcp/frZJOn00Aekb8WZ+YHRu1Rt22VO8BKSw4NBrIXzJEw5
	hC0NRDyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeOUW-000000016ed-2ucV;
	Fri, 18 Dec 2026 03:18:44 +0000
Received: from mail-dy1-x1333.google.com ([2607:f8b0:4864:20::1333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeOUU-000000016de-2vYq
	for linux-mediatek@lists.infradead.org;
	Fri, 18 Dec 2026 03:18:43 +0000
Received: by mail-dy1-x1333.google.com with SMTP id 5a478bee46e88-38431138772so1733344eec.1
        for <linux-mediatek@lists.infradead.org>; Thu, 17 Dec 2026 19:18:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797563922; x=1798168722; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zf6edHXZ2p3YubPsCA8l79JGi+vJV3ODL0JbnpwvaQo=;
        b=g+w11SMUj1uFC6wRiomWLH+K/LZAwepPljEBxjb90tUk1UZxrjchSD0K2XJTTNHoMb
         ao7u8zwB0zL4byjkvXJvrBtFbRwVNoNmevWvPkiNctQEMnIexX7nHVojPhGd0hY+aKA/
         MMFJDIgPbpgnKii0L6xFHCR2r3SY5pxdBH5d5LA2xGR51ChTbWeSSzI5ZvO/fZsB/Lk9
         Z97DPYtrIsNmUWubS8dqV9Q6+DixqVJaw7Yce9cF76++IxcrhyqpHX0z4QPLKKzWlzMf
         LV4SgBwQXqgw83Pm8LOYOGIyBMYJE0smgmovkILPZvvXih3cZisGxt2j9O4pzvtinI9F
         +Y/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797563922; x=1798168722;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zf6edHXZ2p3YubPsCA8l79JGi+vJV3ODL0JbnpwvaQo=;
        b=S4qbDN1dyJowrQcTrXtmoQohD90p62FMTWklm7z9LcrUfkHXeMj7ritjf/uip46nbh
         /na7+Kz6VxURarRhdd7BCTpKH9Q9nbaXx/yStgHJRT6leY8kBCiBe9AEhvUGjo9UBrpN
         2IwM4ydEQJDUc+T5GTBEcbx0WskBH6efz10SLdDxi+nf5mMBDcgFZNLrFQh2y/85k5iu
         NRXHKbzkAndDS5kp/2R4rQa56h/kNeUuiy9nqBGsYwn5w1FgYp5RsOPySucIInmDAQ31
         Ho4LPU5RkLxHVDTcGtbHO8XIV/JrXMxmmYg8FqEQf42IIWWSSXHGIE01rZ4WIkglvfKn
         JlzQ==
X-Forwarded-Encrypted: i=1; AL+hErErsM8J9WAT/mYWvPOxGbaEDdBdl0p51mV7MGgZdbTx10P18Ajp9Cn+RLpTQ8TOFbF9pMWSUU7IUShEgKuAMw==@lists.infradead.org
X-Gm-Message-State: AB4q+uE413TjYOtNnb6GWjazOwEvCZY1RvQk8NXioPOMBXysKnR4nyzD
	L6zigx+nKkUunBTsnVSqHou4KfiM29QzcLIcU/oN+n1L5gZ5cCNUBCd2
X-Gm-Gg: AZFdTZfzmesT+Zv2ypyzRLw63DR2SCsoI2OXK17uUKV/MPffGIU8p6IF2xdVhsqemng
	TvPXOo6q2sTKlNmNkzKZcGZNsKVcOqfDBuxLS6czDQvUkG4rcGuiz+2W/eiox1anRitBIuhaSch
	Zyiz9QF5+dv0ZU9DDU1SOMe+Zg8n2UNDJGLjhPv1pSmsXLvIQUm4gQf2/5Hofu5nezNzAjTa07g
	IGBGcUdP5HT6ZRrZcyXTud7vuSW9xsTGwnSY1N5s77qBkVDdBgIuT6+QydFbQUMpwRzAiMGueuV
	0jD3ZqWuNr5UVOUl1F0Y2ohEdEjnUKz7tLHutB+CBWEH9pQh/KCDCn4F+2OTTWOYCxNkHLyg8X7
	C+EJmt8JZGli6wjBjOk0prQV+OkjMiIkmUkEg2h4Pkw56q2k2aqx8y4w1zzfpvIaEsfxDlhYn36
	kv7m7udAQLeWKTSHfB/CqG/o+dowiOqruz3jdDSbUbB8DcTLBqbn7whl6KNMnamwOpV9WdZFVZy
	ZVpuW9Ep4slWDhFcdcpU+mx/AtjECiuHbqXbGXdrVh73WdTKXv7JtYGGYQJkCe285beJmzDXaJP
	6E+03VlhFTvgST6wK8eBdJYH3kj7NdcwNXxWEwwsyI7+3PPnyAhOOzc=
X-Received: by 2002:a05:7300:748e:b0:389:d450:8e4d with SMTP id 5a478bee46e88-38a84d4fec7mr881619eec.7.1797563921497;
        Thu, 17 Dec 2026 19:18:41 -0800 (PST)
Received: from yyh-VMware20-1.. ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a58a6dfcesm18099640eec.18.2026.12.17.19.18.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:18:41 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Ryder Lee <ryder.lee@mediatek.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>
Cc: Rob Herring <robh@kernel.org>,
	linux-pci@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	Hans Zhang <18255117159@163.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Yanghan Ye <yyh94306@gmail.com>
Subject: [PATCH 0/2] PCI: mediatek-gen3: Fix link training delay and clarify DT speed handling
Date: Thu, 17 Dec 2026 19:18:32 -0800
Message-ID: <20261218031834.2719139-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_191842_750491_C6C1D8F1 
X-CRM114-Status: UNSURE (   5.68  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This follow-up series on top of commit 78b62050105a ("PCI: mediatek-gen3:
Fix inverted max-link-speed comparison") addresses the issues Bjorn
Helgaas pointed out during review:

1. Use the controller's hardware maximum link speed when calling
   pci_host_common_link_train_delay() if no DT max-link-speed limit is
   configured, so Gen3/Gen4 controllers do not skip the mandatory 100 ms
   post-link-training delay during probe and resume, while preserving
   hardware register defaults in PCIE_SETTING_REG and LNKCTL2.
2. Clean up mtk_pcie_setup() by using a descriptive variable name,
   checking of_pci_get_max_link_speed() explicitly for positive values,
   fixing the missing trailing newline in dev_info(), and documenting
   pcie->max_link_speed.

Yanghan Ye (2):
  PCI: mediatek-gen3: Use controller max link speed for link training
    delay
  PCI: mediatek-gen3: Clarify DT max-link-speed handling

 drivers/pci/controller/pcie-mediatek-gen3.c | 47 ++++++++++++---------
 1 file changed, 26 insertions(+), 21 deletions(-)


base-commit: 78b62050105a27f8a7cef9834334b6ba0f2d2f0e
-- 
2.43.0


