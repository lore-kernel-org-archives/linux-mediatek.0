Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27328606A69C
	for <linux-mediatek@archiver.kernel.org>; Sun, 13 Dec 2026 08:33:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m8AbkoqI;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PFoZLkZN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Cc:To:In-Reply-To:References:Message-Id:
	Content-Type:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GvLuOVP3kT63VVHc/4u7CCAM854yNxpfmkEyutBnW6E=; b=m8AbkoqIpab9cQCJy2k0nPEO8K
	QfaaEjvl6+tu0rotCoNkdgy0GrdjnjaWx3Rk6k/WWvkdrfG4HcIPLTuRiC5ChapsguyhzUdAp0R3W
	Q5jcTu3+maggTeuaKdPdFKyUoNL4lKXrc7pm3jGqKyotbPG3p8KZuR6sjnNFmIUt0stuQ+AXWnpRS
	BZ/KzG2AV65/3eM2icX87Pc2QaykzW7+WDbn3sL2Maz9Jn2ijUK+P4yCbJUB6TkO47KkXBN/CMb5T
	eLYGDBqemnODHKzyRllIREikwNSs/PyVOjcbLl4NyLCQGRMSO6AdzmeMLF61198jC40P5IbidlIzk
	inIz9iGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf1G-000000049er-2Iow;
	Sun, 13 Dec 2026 08:33:22 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcf0y-000000049BC-3jtn;
	Sun, 13 Dec 2026 08:33:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A2B3944D81;
	Sun, 13 Dec 2026 08:33:04 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150784;
	b=zPVEyeV3fYUwd3YzuGRadOO8eUoX60vE/w+NjczmXtadyyANntZ+g77KagNc8bNi5/tA
	 QkEvkyr1OxrquPLsuRp7lVWJS/79h0DGkWyvVmKJ7SK3ditiJlDE7sQfIYyJAjLPfcDc5
	 ZFhP4PULWvpS7ywj6fY/vQkYOYCZnpY/cgwGj2mZ9foFMR2upQLIBrghuQhjyfLgJXVAG
	 OSWpjr/P2RDuR/GICZeWMLweL55kEafHA1KENXeisH3pMrZIWxiuFd3p5estcjdhTusHZ
	 /MO8Lkc4ue6H0A2Y3th5TZsg+RBaURcfFOl8Q1yxgvDJBIeZ9XCCnC6jX6yODekjHlQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150784;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GvLuOVP3kT63VVHc/4u7CCAM854yNxpfmkEyutBnW6E=;
	b=A5Fbty83HVeU3NFr8wFeTrsbaOmqvIGPUnnmVe/3p4E6hFAN+EHEpmgpZrlNTsav2s5k
	 AZN4AJeudzCTuI3gmJJclG2fboJPEISqflNL1hfttWtGMmjtH4oO68xy/Nyv0qJrzraKS
	 X+s7C+KKYLizdMhqM9PT2T1f3wXc9bW4vObxee63HIY6eIn428LoxJCHXbBycGCLotNRa
	 N9MHYwXdkThwjxc75GvUj0CAXTps3mwhoXh8ilCqlv5CsXJz+Gzx1rdvZRCnJ8/vwLKiE
	 DzvmAfKmIt2MuvBBcol41Ut0MdCI/BHAHzQB4DwFDFNhloDe/07DPUdiGCPVUOZgKTA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EB1FD1F0157A;
	Sun, 13 Dec 2026 08:33:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150784;
	bh=GvLuOVP3kT63VVHc/4u7CCAM854yNxpfmkEyutBnW6E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PFoZLkZNeoQSXJFTpwXC+mJzPNeQlsMdSzCgdvY6WDEQpCIQc/rwgrdu1tmnrW54K
	 lr+SjXpX3+ynNYFg40WB2GIfuRlyXsUKIDaKujYfHykXLkGN5pNOMzVYhcHEhVid33
	 Hs5jymIZ/oFYz51IEijgVM5zivy/oW+Ni5ui0UTPYNOr0pTafTxvwqYSwHCuncCNlk
	 xleVpOhk9eEj6vALg3O7S2fr9ApXOvlanLDFf1NgtC0aWEZ2a+cA6t21fcMfs1AYyb
	 qR3lrqNIjDlaiPafq9Zmy9/jSR1svNNH6Z3vEEImyUE9Yta9eyHTxR+mLOXnAPiyuo
	 FgL7y8Xfg8YSQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 79CE553294;
	Sun, 13 Dec 2026 08:33:03 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:03:04 +0530
Subject: [PATCH 3/4] mailbox: mtk-vcp-mailbox: Set the TX done poll period
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-aries-vcp-mbox-fixes-v1-3-1718fed60012@yahoo.com>
References: <20261213-aries-vcp-mbox-fixes-v1-0-1718fed60012@yahoo.com>
In-Reply-To: <20261213-aries-vcp-mbox-fixes-v1-0-1718fed60012@yahoo.com>
To: Jassi Brar <jassisinghbrar@gmail.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Jjian Zhou <jjian.zhou@mediatek.com>, Chen-Yu Tsai <wenst@chromium.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150781; l=941;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=VcKroptovzFmhuNK1RquRTOs36TZZkrrYVYGsn2PUBM=;
 b=BO2NA8bm1PFBkYWWkGPZ5+fqSOJ1OPucA3wGsCLh+hvqb9deTb576hroEAH+1d2CRI3LZzWLl
 /LxzC5yRwcdDFfTgDqv3p+oJHRXL2uJEXCGWEgYOcNZ9dkKzZX05hLi
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Content-Transfer-Encoding: 7bit
X-BeenThere: linux-mediatek@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-mediatek.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mediatek/>
List-Post: <mailto:linux-mediatek@lists.infradead.org>
List-Help: <mailto:linux-mediatek-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mediatek>,
 <mailto:linux-mediatek-request@lists.infradead.org?subject=subscribe>
Reply-To: venkat.yadlapati@yahoo.com
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_MSGID_YAHOO,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The controller polls for TX done, but leaves the poll period at 0: the
poll timer of the mailbox core then fires again with no delay, spinning
until the message is consumed. Poll every millisecond.

Fixes: b562abd95672 ("mailbox: mediatek: Add mtk-vcp-mailbox driver")
Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 drivers/mailbox/mtk-vcp-mailbox.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/mailbox/mtk-vcp-mailbox.c b/drivers/mailbox/mtk-vcp-mailbox.c
index e4f40c963384..8c04b36aba98 100644
--- a/drivers/mailbox/mtk-vcp-mailbox.c
+++ b/drivers/mailbox/mtk-vcp-mailbox.c
@@ -118,6 +118,7 @@ static int mtk_vcp_mbox_probe(struct platform_device *pdev)
 	mbox->ops = &mtk_vcp_mbox_chan_ops;
 	mbox->txdone_irq = false;
 	mbox->txdone_poll = true;
+	mbox->txpoll_period = 1;
 	mbox->of_xlate = mtk_vcp_mbox_xlate;
 	mbox->num_chans = 1;
 	mbox->chans = &priv->chans;

-- 
2.56.1



