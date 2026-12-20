Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69CA5606A688
	for <linux-mediatek@archiver.kernel.org>; Sun, 20 Dec 2026 15:58:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QrIWCMib;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OQvJ8EF2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=CRodYml3hPeC94kXj3reP3qSfo5Af5GJSs5R6+H/BXM=; b=QrIWCMibSvCPnO
	xbgNgf2zmfsOx7q38c8A57bcRv2rIn4Syi6TPzBY+aQ7GCLmURJh2IHq93WMMfBAlo29Cd5lxF6LU
	Esggk1hYZMoD305f/F0jLqHZmwSgR5ze+Ku3Oj3mtrjso+1r/cjrnHUdjHtMKStkZJ/WfKsMjhYLv
	9zXlOp3KXYJRj15qXqK+wqwt+o9sagsmGBNB8M4Rq3JfKLWN167qWAZyxHFbK/xZtMDkZKnNO7dEJ
	0Dk4xojRIxdMhwlU7XyQ762/QeUwt9eJPC9eC61Loeu3KhSmcFbsiwLv/nh75vgbXGZKUOxAznHDp
	xMV5a40hU7Axt+6YY8WA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfJIc-00000006VXM-0Rot;
	Sun, 20 Dec 2026 15:58:14 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfJIa-00000006VWd-2qbp;
	Sun, 20 Dec 2026 15:58:12 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9B7704364E;
	Sun, 20 Dec 2026 15:58:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 086C61F000D9;
	Sun, 20 Dec 2026 15:58:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797782291;
	bh=CRodYml3hPeC94kXj3reP3qSfo5Af5GJSs5R6+H/BXM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=OQvJ8EF2ZFTN2g9hcQGqF4omOfO/kMav9pcf6ACLRbuS88HF8XwYcZChHhrx9F/Y8
	 NlZN6px9HLC+Xt9Scs7hzQMW0I8VwHrehXgkS+BFjGscD/UqxOpKqH03yClL0C8nqz
	 4ygQiIfPoq7uRgbo7ABr0XHRKDiS5JUnuUEjRMjvhfrWHe1z/du+9+O4rr0VAx6ohA
	 ofSicogcGuSqyxrLgGWjQakSjaLzyQyqdovdoY9o+pZBo4+eSB2Ytm6uLzVO+6ScNV
	 yNNL9MMn5cnBcT84SzWybtIyOrYKats/cf06ymPnYVF1dC8zktFrmG+Bcib3hevuhO
	 tgFNOs0as8KgA==
Date: Sun, 20 Dec 2026 07:58:10 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Cc: dormancygrace@gmail.com, Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit
 <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 Joris Vaisvila <joey@tinyisr.com>, Felix Fietkau <nbd@nbd.name>, Daniel
 Golle <daniel@makrotopia.org>, Ahmed Naseef <naseefkm@gmail.com>
Subject: Re: [PATCH net-next v7] net: phy: mediatek: support the MT7620
 embedded PHYs
Message-ID: <20261220075810.6a44138b@kernel.org>
In-Reply-To: <20261218-mt7620-fe-phy-v7-1-0321d629b44c@gmail.com>
References: <20261218-mt7620-fe-phy-v7-1-0321d629b44c@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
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
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 18 Dec 2026 16:21:26 +0000 Gleb Pesin via B4 Relay wrote:
> The five Fast Ethernet PHYs in MT7620 share analog registers at
> PHY address 1. Several tuning values differ between the MT7620A
> and MT7620N packages. Select them using the Ralink SoC bus ID.

The sashiko review comment looks new, don't have time to investigate
so please repost in 2 weeks (after net-next reopens again)
-- 
pw-bot: cr

