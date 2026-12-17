Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22876606A31D
	for <linux-mediatek@archiver.kernel.org>; Thu, 17 Dec 2026 13:57:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y37n5kGv;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZIizCSAq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lHywGmtqMcK68L92f3iXBWnJp9JtsJoKUUJrCZXquOY=; b=y37n5kGv5nAuQX
	qt4cGFMq8wap7+nFdq/1X54YUy7Mm8oXUWcuigRhozoJjfb9/2i8O+6yytGL7HNY9YCqICFoMNakH
	FXDb/yu5DnjXR1WOQA0oPdFn+qi8aq/6QlZ1ad8BEYFadFOkF5l3CQH9CGGL4UcGW4bhuV58cnsyI
	P74Acg5yGDNPysGikmK5IO4dvtBfaZ6N0Y9kIOCarRZpQbxBoZ6yEprxa9+wtpxdi+vDpzVx2KUyJ
	vyHZkeScaJoLBtIJqlC3JlW9rWBMQJt9C/OEmU+C0OyYIi3lJlLRzR27uEzeKTspi4IBGrPoYqqf8
	LcLoaS95RDYcMbZCYqaw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBzA-0000000Gx4J-3Yuk;
	Thu, 17 Dec 2026 13:57:32 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBz9-0000000Gx3d-3OQl
	for linux-mediatek@lists.infradead.org;
	Thu, 17 Dec 2026 13:57:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F35DF614A9;
	Thu, 17 Dec 2026 13:57:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 723D11F01564;
	Thu, 17 Dec 2026 13:57:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797515850;
	bh=lHywGmtqMcK68L92f3iXBWnJp9JtsJoKUUJrCZXquOY=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=ZIizCSAqZK2pFNDWCU9OS5GHPe9vri6bt6GlcoWrJdsrOCBaU9IwxZZHwjb/37FW3
	 h9YZsY9W3FPounri/wwYk5fgggtI6bYxPsBUNG9GOKd3aw5MIZXbMtiJJMoNuUxkcy
	 wBvhjZ3bNzA74hUBQtcYBT52+kKeSi8qdZVCq7Fa2gwCE+/q/CksGUB+8ByCd2rFLH
	 l/MxM3kcpWMPLBzocG70CpKNcywC0WhQg0yUUkaloi2YPsMVLiS7tU9CwI0+NJdA06
	 SlKqYgk1SJUS+bOMj3wfLYFrWDhwHrq948dtPtlgDkS9WTN9BEQzMZfNs+Q4xmbh1V
	 fiTk7ECvPdH8g==
From: Manivannan Sadhasivam <mani@kernel.org>
To: Ryder Lee <ryder.lee@mediatek.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, Yanghan Ye <yyh94306@gmail.com>
Cc: Rob Herring <robh@kernel.org>, linux-pci@vger.kernel.org, 
 linux-mediatek@lists.infradead.org, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 stable@vger.kernel.org
In-Reply-To: <20261211014906.2957119-1-yyh94306@gmail.com>
References: <20261211014906.2957119-1-yyh94306@gmail.com>
Subject: Re: [PATCH] PCI: mediatek-gen3: Fix inverted max-link-speed
 comparison
Message-Id: <179751584707.107641.11410340834812407985.b4-ty@b4>
Date: Thu, 17 Dec 2026 19:27:27 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.16.0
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 10 Dec 2026 17:49:06 -0800, Yanghan Ye wrote:
> In mtk_pcie_setup(), the controller capability check tests
> `max_speed <= err` instead of `err <= max_speed`. As a result, a valid
> max-link-speed limit lower than the controller maximum (such as Gen2 on
> a Gen3 controller) is silently ignored, while a speed higher than the
> controller maximum is accepted and programmed into pcie->max_link_speed.
> 
> Invert the comparison to `err <= max_speed` so pcie->max_link_speed is
> only overridden when the requested link speed is within the controller's
> supported capability.
> 
> [...]

Applied, thanks!

[1/1] PCI: mediatek-gen3: Fix inverted max-link-speed comparison
      commit: 78b62050105a27f8a7cef9834334b6ba0f2d2f0e

Best regards,
-- 
மணிவண்ணன் சதாசிவம்



