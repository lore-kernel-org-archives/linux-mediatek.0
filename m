Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71EEC606A697
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 12:50:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kJImyAOU;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=PZWTorfZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Content-Type:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Ip/E7qWVGv+VbsCrsu3K/TNzLjh9vpsppDeIn6A9oFY=; b=kJImyAOUlO1dVr
	Rryrfd285UwSSyf1PzZKs4plmmEPGCbuO9drIqIIjzlpzj3oOl9BvDRbwh/XTxSA7YBSRA33B2Dep
	v2zhWgofkQ7UpL074dxU+64XWx0JZa5VakmOSM+78hGfJeWTA0lWSQnj+O38boZ7PyT+qulY7RiI4
	fW5LLw9oklBHfVxIU8aA8A8Enj2YdpPs9kQbLbeB90k8Hy42VwTWHw7x1R2YtH2Dv1SB90HeVSBKi
	TcqY0KcYVr96ICEWSOvQ8aorcvthUltEh+PzsPLC706bvzLANNelXWfsNFVGLnPl8aoGlLBdGz+Lz
	qrrQ94zvcJTGr59xz8Vg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdbo-0000000F6ZH-0SEo;
	Thu, 10 Dec 2026 12:50:52 +0000
Received: from mail-m49197.qiye.163.com ([45.254.49.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbdbe-0000000F6S7-2AuE;
	Thu, 10 Dec 2026 12:50:45 +0000
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7076bf72f;
	Thu, 10 Dec 2026 20:50:38 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: netdev-bot+sinfo@kernel.org
Cc: nbd@nbd.name,
	lorenzo@kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH net] net: ethernet: mtk_eth_soc: Fix potential PPE hash table leak
Date: Thu, 10 Dec 2026 20:50:37 +0800
Message-ID: <20261210125037.180743-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179449213543.2168702.9560735261651362363@kernel.org>
References: <20261112-88a3a7ff32-net-mtk@mail.sdu.edu.cn> <179449213543.2168702.9560735261651362363@kernel.org>
Content-Type: text/plain; charset="us-ascii"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2600177ef03a1kunm0d611b8a93863
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaSE4fVklDH0tLTExDTx9DSFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=PZWTorfZSbWa+SQ86I7doLfLdmMYNVgiz2ga1n6foIRLeTlVS+0ET4BSymYWVQ7o5w+U1FUZRxH7PxxGDDh0Jf0KZr/VL8WpIEkseLlilJGCk58zvfSxaUWSYd8oe06m2QMEv5QEpmvW+tOSdzfjo+7GO003Vl8r/+fVvC3SOgE=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=Ip/E7qWVGv+VbsCrsu3K/TNzLjh9vpsppDeIn6A9oFY=;
	h=date:mime-version:subject:message-id:from;
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_045043_243719_61B98DEA 
X-CRM114-Status: UNSURE (   4.06  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Sorry, I don't have access to a MediaTek board with this Ethernet
controller, so I haven't tested this patch on hardware.

Thanks,
Guangshuo

