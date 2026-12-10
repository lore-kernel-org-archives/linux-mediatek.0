Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77193606A339
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 10:40:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kyYgDF1i;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Mc6By+4Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=M9ZMDYF8R6wnDwXmtDoMaQ9KqmRBYEJxAsUaESxAKOQ=; b=kyYgDF1i7z0hx9
	Z+HMRpRkxwrHtLrm0Ezvhx0o9xw8M8yQSRya0kM+vSVBTWaXWQmTXGj2bQZRQAkYszmk+3c1IvvYY
	wTcp28ReuWznI9bnlwoH8XwQjcXmQxl0+whsoR+bv6knALBQx6n05KUJHSDI36b5LSpwgdJGFsI35
	Lw1Iyv6Fc7sEOaRa2eIYpIhheWxUi6f+GlZGsK2PRLmer+zkid9v1OCGYjFkWLOfJOqT8yInUjn9v
	VzyPVDL8k76migyqHLCjM0MdCokf++rxEBfie/6+AdyX7V72qehk+ehPgUyGImJtTsROoXtDoKNZf
	1aavCEEMoNAz+5xyGJOg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbZO-0000000EbGB-0peH;
	Thu, 10 Dec 2026 10:40:14 +0000
Received: from bali.collaboradmins.com ([148.251.105.195])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbZH-0000000EbCV-3uqh;
	Thu, 10 Dec 2026 10:40:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796899206;
	bh=WvkJ8EJsIKbfZ4Y0jwg9CPZ6tMLjpjORUqo/Rsxop2E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Mc6By+4Z+IEzWlZ8nqmyE1bmRP5UB5eomDyqTDfFS9NGu++D/gGERwJr/IVdfhckV
	 N5N/t5/TcII+LaS570+fav9plwH8JvutzsnhVMqTSopsCjPgC8WtbGFjdK5nt+E3a9
	 8liiWzxAaelbZRlxUkX4K5rUyLdjTYcuwAaJUw0Vr2Fr4PtFdqd7RJ6pgpgILH68ta
	 KLhmIZklgghxb29WolotfF1JwfwEBPHPxFq9zcXApe9tX75r5sJ/VfwPFaKUU0dMcc
	 KYqsFjRB3/CvR16YbucYj8R6IPUgeUv3V9vnrFIw7O2I5rMj3/HOkD57iftkkJ2Mzz
	 xNXCMeKzkkcjg==
Received: from IcarusMOD.eternityproject.eu (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id B422417E02C7;
	Thu, 10 Dec 2026 11:40:05 +0100 (CET)
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
To: abelvesa@kernel.org
Cc: sboyd@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	nfraprado@collabora.com,
	gregkh@linuxfoundation.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	kernel@collabora.com
Subject: [PATCH 1/3] spmi: mtk-pmif: Fix bank register offset calculation for RCS irq
Date: Thu, 10 Dec 2026 11:34:38 +0100
Message-ID: <20261210103440.11083-2-angelogioacchino.delregno@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210103440.11083-1-angelogioacchino.delregno@collabora.com>
References: <20261210103440.11083-1-angelogioacchino.delregno@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_024008_123740_03E033FC 
X-CRM114-Status: GOOD (  10.17  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Each SPMI_SLV_xxx_EINT register holds four interrupt banks, with
eight interrupts per bank, where one interrupt line is one bit.

The bank calculation erroneously divided `bit` by 7, but that
variable is supposed to be [1..8] and not [0..7] as per what the
find first set function returns.

Fix the calculation by correctly dividing `bit` by 8.

Fixes: 078117963b2c ("spmi: mtk-pmif: Add multi-bus support for SPMI 2.0")
Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
---
 drivers/spmi/spmi-mtk-pmif.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/spmi/spmi-mtk-pmif.c b/drivers/spmi/spmi-mtk-pmif.c
index 4d5c5f2b9543..bc36855eba91 100644
--- a/drivers/spmi/spmi-mtk-pmif.c
+++ b/drivers/spmi/spmi-mtk-pmif.c
@@ -513,7 +513,7 @@ static void mtk_spmi_handle_chained_irq(struct irq_desc *desc)
 
 		while (val) {
 			u8 bit = __ffs(val);
-			u8 bank = bit / 7;
+			u8 bank = bit / 8;
 			u8 sid = ((i - SPMI_SLV_3_0_EINT) * 4) + bank;
 
 			val &= ~(PMIF_RCS_IRQ_MASK << (8 * bank));
-- 
2.56.1


