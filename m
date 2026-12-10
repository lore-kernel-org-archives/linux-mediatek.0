Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8212606A331
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 10:40:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D9w5K8z3;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=o8OBz3hL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6Jy/zmnU4Y7mylAqCohl/w3lHjHInhp+crSbDc6Ba9Y=; b=D9w5K8z35Wm2wr
	3vPYZ26Q+q1nNa2Rx9iMFCxLmdaKpk3rvxn/vvGFRRXkDGD4m3NrYyoKw6ybTfXhwYTuq8wMkD+QC
	sXUlaLLAoZpnzpnGyJtsp3rFrtH1k5z3ZWPQztuCeA6pP2dr+zHN8TTMzNRUax+HBcoshDm/JL8lj
	Z2hjgnSchrxUOtIRsxDqznP0RhMz3cL1dcF18IqV7a8IcGK1mvYldQejqXMxN+tOC4i3VmpNTgEgt
	5pzbSek5dLXQrETW85/ryk1lCSyCHk6yVIDoMEpzSsvda0V6ga6uZ3JW1+sfKoE+EjxpODCHPHqRN
	U1KItwrB/5ADtw7uvcJw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbZR-0000000EbJG-2f43;
	Thu, 10 Dec 2026 10:40:17 +0000
Received: from bali.collaboradmins.com ([2a01:4f8:201:9162::2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbZJ-0000000EbCg-1OkT;
	Thu, 10 Dec 2026 10:40:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796899207;
	bh=QW+kI713Q7R7EplZnI0WaXxJT/VuO71DzrTlvOKcuOg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=o8OBz3hLwPwPpvSvZ+mL15Az2iB25a+yWgn7MnhvkQxEPa2bhVzBVoQLLyaDF4yLn
	 lzi3ar5ET8HtEc2myyrWkGKc6KRSaPmYGfQBGpL4LjPZ2f5nH/DgPLr6+Rk9Bw2qIb
	 4yFu9jQ5XnsZVRNXyBkmq91zaeyOPuSPjEGAxRfAsDejHUEcdORb44GOcxinpW6Ya+
	 j/J9FVEVyLrdHcG1wWSq5Nu4IVOADacNym7MMcs1CXGSQw9d12RMhyAV8V5dvuHbpV
	 A1Pnmd0JKdEQ33gsvxvyTlkAzSaNUTNwasthL3HptDrwUnZasQ3pcKIbeOF16zkmQj
	 0pdbGbU4tC9Bg==
Received: from IcarusMOD.eternityproject.eu (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id C081917E0955;
	Thu, 10 Dec 2026 11:40:06 +0100 (CET)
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
	kernel@collabora.com,
	Chris Chen <chris-qj.chen@mediatek.com>
Subject: [PATCH 3/3] spmi: mtk-pmif: Set up the SWINF channel before adding the buses
Date: Thu, 10 Dec 2026 11:34:40 +0100
Message-ID: <20261210103440.11083-4-angelogioacchino.delregno@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210103440.11083-1-angelogioacchino.delregno@collabora.com>
References: <20261210103440.11083-1-angelogioacchino.delregno@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_024009_555104_DAD1F1A3 
X-CRM114-Status: GOOD (  12.29  )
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

From: Chris Chen <chris-qj.chen@mediatek.com>

The SWINF channel registers are only filled in once all the buses have
been added, but spmi_controller_add() already probes the slave devices.
Until then the channel offsets are all zero, so the slave drivers that
probe from there poll PMIF_INIT_DONE for the FSM state and write their
commands to it: the reads time out with "failed to wait for
SWINF_WFVLDCLR" and the writes are silently lost.

On MT8894 this drops the RCS ack and the IRQ setup of the MT6363 PMIC,
which then never reports the power key.

Set up the channel before adding the buses.

Fixes: 078117963b2c ("spmi: mtk-pmif: Add multi-bus support for SPMI 2.0")
Signed-off-by: Chris Chen <chris-qj.chen@mediatek.com>
Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
---
 drivers/spmi/spmi-mtk-pmif.c | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/drivers/spmi/spmi-mtk-pmif.c b/drivers/spmi/spmi-mtk-pmif.c
index d93a8da8c8d6..6a582154aeba 100644
--- a/drivers/spmi/spmi-mtk-pmif.c
+++ b/drivers/spmi/spmi-mtk-pmif.c
@@ -821,6 +821,14 @@ static int mtk_spmi_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, arb);
 
+	/* The slave devices may already be accessed while adding the buses */
+	chan_offset = PMIF_CHAN_OFFSET * arb->data->soc_chan;
+	arb->chan.ch_sta = PMIF_SWINF_0_STA + chan_offset;
+	arb->chan.wdata = PMIF_SWINF_0_WDATA_31_0 + chan_offset;
+	arb->chan.rdata = PMIF_SWINF_0_RDATA_31_0 + chan_offset;
+	arb->chan.ch_send = PMIF_SWINF_0_ACC + chan_offset;
+	arb->chan.ch_rdy = PMIF_SWINF_0_VLD_CLR + chan_offset;
+
 	if (!arb->data->num_spmi_buses) {
 		ret = mtk_spmi_bus_probe(pdev, node, arb->data, &arb->bus[cur_bus]);
 		if (ret)
@@ -838,13 +846,6 @@ static int mtk_spmi_probe(struct platform_device *pdev)
 		}
 	}
 
-	chan_offset = PMIF_CHAN_OFFSET * arb->data->soc_chan;
-	arb->chan.ch_sta = PMIF_SWINF_0_STA + chan_offset;
-	arb->chan.wdata = PMIF_SWINF_0_WDATA_31_0 + chan_offset;
-	arb->chan.rdata = PMIF_SWINF_0_RDATA_31_0 + chan_offset;
-	arb->chan.ch_send = PMIF_SWINF_0_ACC + chan_offset;
-	arb->chan.ch_rdy = PMIF_SWINF_0_VLD_CLR + chan_offset;
-
 	return 0;
 }
 
-- 
2.56.1


