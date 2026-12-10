Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEC94606A32E
	for <linux-mediatek@archiver.kernel.org>; Thu, 10 Dec 2026 14:52:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rb2BHtWu;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=huPGFtLN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YYt5KKrGJ9uDgQpqdRxI9WvUpV7KEDsezzke4F8Ah7A=; b=rb2BHtWucUZ4B3fYz5Vwo/HUAS
	xc5zDrT9Xfki4MBq9whJgRybWdc99NboOmpj2P/Gv13ASjdpIR1I2eTyqkj45uNwOBRbgdUOrSi3c
	R+ICsfPayv92SSzlYiSSsJl64lU2foY1sLMx+fuHsnXSIxd2rfB8Dpteg1SNcTj8M+ZhVy/86RLko
	erBtn6QdAKwaC+IqM8D928L8sl+D+G9weQDW4zzaGTh7rPu+gNoyrh0Oqx+GDK/34/BPCN13ObgY1
	YS0AU+7uWJ6DHFE9p1XvdXQcpv8ds/rC/29jEUZs4dEAeR2ytyWLEUrxMalANchKCylkJuvnPBf96
	+f6PSgTQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfV8-0000000Fb44-1lxz;
	Thu, 10 Dec 2026 14:52:06 +0000
Received: from vps0.lunn.ch ([156.67.10.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfV6-0000000Fb2S-0XvU;
	Thu, 10 Dec 2026 14:52:05 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=YYt5KKrGJ9uDgQpqdRxI9WvUpV7KEDsezzke4F8Ah7A=; b=huPGFtLNpFjoBK6hXYQkRiKdR6
	9DzJXoFzJ2y8uzAqxVYDKNoNca3k9WjInoUR0D/+BPCKOowqdPmvW3sP3Scx3Pcsq61WzIUxziyRo
	O0eFLcclihpXDZHZ1GRX/AkTXGrLzd4nR8lfnqp85cGU3DLg49EJCX0LUjn3jX0XC8hY=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xbfUn-004PEG-UM; Thu, 10 Dec 2026 15:51:45 +0100
Date: Thu, 10 Dec 2026 15:51:45 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Chukun Pan <amadeus@jmu.edu.cn>
Cc: SkyLake Huang <SkyLake.Huang@mediatek.com>,
	Qingfang Deng <dqfext@gmail.com>, Paolo Abeni <pabeni@redhat.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	Daniel Golle <daniel@makrotopia.org>,
	"David S . Miller" <davem@davemloft.net>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH net] net: phy: mtk-2p5ge: silent LED error in no pinctrl
Message-ID: <2e6d45c3-7d5b-4f89-a69d-a1238e9ab733@lunn.ch>
References: <20261210100000.332060-1-amadeus@jmu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210100000.332060-1-amadeus@jmu.edu.cn>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_065204_164885_D197CE2D 
X-CRM114-Status: UNSURE (   6.16  )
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 06:00:00PM +0800, Chukun Pan wrote:
> Some devices do not connect the LED to the PHY, therefore the
> LED's pinctrl does not exist. Ignore error logs in such cases.

Doesn't this mean the DT blob is broken, declaring an LED without
matching pinctl. So we do want the error, so that the broken DT blob
gets fixed.

     Andrew

