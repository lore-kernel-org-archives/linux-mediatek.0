Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8F29606A683
	for <linux-mediatek@archiver.kernel.org>; Fri, 18 Dec 2026 16:29:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AUsnzvmf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VZLhKZ+rxXgnCLHHfaYJ8/6TnKRqj8jZ3JOsp9xUGHE=; b=AUsnzvmfCzdNs8qYn/n1dvd556
	6craVM2lmUyWt0ZW4TVZdXAXNxJQMeXovcVdIxaEwYiRaBkeugFySVPZCNI3CwKvWHg3oC1PE+t/G
	Nge3tWvgsXTpmhNcHpKyYSsOBfw3ktsORaFIQyMAIGAS5VAxbR+v3Js0mcqCXygljBTZdok+9pzPN
	gTcwQaTyQGtewLODyj2vB9Z7JjdH8Dt5sGVuVkGY7NM2R/6VXhDQeBMBacKQppOlRTuVyQKk9z6To
	RobJMkJVN9xC6JW7za6Ec36jhrnNIfBbgQNHcBYuqaEU5L2gXZBrVnrNzCaMefVvT/M+KvG6tI8wM
	sEuUHkFg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeaqB-000000037ch-14vT;
	Fri, 18 Dec 2026 16:29:55 +0000
Received: from pidgin.makrotopia.org ([2a07:2ec0:3002::65])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeaoX-000000036Bn-1xec;
	Fri, 18 Dec 2026 16:28:18 +0000
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xeZ6G-0000000045r-37CX;
	Fri, 18 Dec 2026 16:28:03 +0000
Date: Fri, 18 Dec 2026 16:27:59 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: dormancygrace@gmail.com
Cc: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	Joris Vaisvila <joey@tinyisr.com>, Felix Fietkau <nbd@nbd.name>,
	Ahmed Naseef <naseefkm@gmail.com>
Subject: Re: [PATCH net-next v7] net: phy: mediatek: support the MT7620
 embedded PHYs
Message-ID: <ayVfD8McndngyXNe@makrotopia.org>
References: <20261218-mt7620-fe-phy-v7-1-0321d629b44c@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218-mt7620-fe-phy-v7-1-0321d629b44c@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_082813_525997_BB4ECC6F 
X-CRM114-Status: GOOD (  13.89  )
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
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 04:21:26PM +0000, Gleb Pesin via B4 Relay wrote:
> From: Gleb Pesin <dormancygrace@gmail.com>
> 
> The five Fast Ethernet PHYs in MT7620 share analog registers at
> PHY address 1. Several tuning values differ between the MT7620A
> and MT7620N packages. Select them using the Ralink SoC bus ID.
> 
> The switch sets GPC1.PHY_BASE to zero before resetting the PHYs,
> so MDIO addresses 0 through 4 select the per-port tuning values.
> 
> Serialize phy_package_init_once() and the shared tuning with the
> package lock. The helper sets its flag before the register writes,
> so a concurrent probe could otherwise start a port too early.
> Keep the result in the package so that all probes sharing it see
> the same MDIO error. Hold the bus lock across page selection,
> tuning and page restoration. Program the per-port registers in
> config_init() on each initialization.
> 
> Share the page accessors and module with MT7628. Keep its exact ID
> match and initialization sequence. MT7620 has a separate model ID.
> 
> The tuning values come from the Ralink initialization sequence used
> by OpenWrt's gsw_mt7620.c (John Crispin, Felix Fietkau and Michael Lee).
> 
> Sashiko flagged the probe race in v6. I reproduced it in a host
> test with two threads and stubbed MDIO operations. Pausing the
> first probe before it locked the bus let the second succeed before
> any shared writes. With this change, the second probe waited and
> got the same result even when I injected an MDIO error.
> 
> OpenAI Codex (GPT-6) assisted with the implementation, tests and
> changelog.
> 
> Link: https://lore.kernel.org/r/af1e2928-07e2-4963-a326-8254076cd265@lunn.ch
> Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>

Reviewed-by: Daniel Golle <daniel@makrotopia.org>

