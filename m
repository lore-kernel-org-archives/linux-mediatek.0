Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E0F6606A333
	for <linux-mediatek@archiver.kernel.org>; Thu, 24 Dec 2026 14:27:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P1W53elY;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=ioMqQQkl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/Ekv+xBAka2gPCve13C+xT4k9A1vG7ZSeQFuMES3XsQ=; b=P1W53elYsTeUUF7u4xC11dIf3n
	dTPGpN4LpmN3UDt3K/IPfn7/rmQBkIb49nV+8jY+lknyaY9759Na2EUfy1ndFkzO2e56zrdx6VUFE
	lnsIv+dWrtUmJTZ+SznSnxaiQjD8DSmzjK/dBOiVmEO5rICmPzgQm1s00kH+xeAcrtLQCc5mh6yZL
	ZJTtIfvzsm7cHqNWQMFvHNAxxfP9V9U3lE52XrecN2KBlW/U+/pDevhoCrg2QP/fk5noU3uKnY6nZ
	0SdXaDDUkUU0v0HsnkJzkvzR5HuNi+9+9ABC/a9lhVlRKH9HUglTmRmz2Th09VwH+aHfMxi6B0kEG
	itT7VcpQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgjn1-0000000FI7n-2eS8;
	Thu, 24 Dec 2026 14:27:31 +0000
Received: from vps0.lunn.ch ([156.67.10.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgjmy-0000000FI6S-1frb;
	Thu, 24 Dec 2026 14:27:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=/Ekv+xBAka2gPCve13C+xT4k9A1vG7ZSeQFuMES3XsQ=; b=ioMqQQkl3DvA3+OkJqUqPx9Kga
	xMwpP1wCw8E4rHiqgE1TlNiLAtTPxwV19ssjEKl4B4NQRqzsMVb44J5NJ4iVnhnaoPhZCOi7RBbHF
	XzQkAn5QtZ5ca/ja/XIqw8aQnR7CmQxajzrSZB/CSo3oqBt8sPJ4qqEDMTmq/5vRvUu8=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xgjmf-006uzJ-V0; Thu, 24 Dec 2026 15:27:09 +0100
Date: Thu, 24 Dec 2026 15:27:09 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: John Morkel <john@morkel.me>
Cc: Christian Marangi <ansuelsmth@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	John Crispin <john@phrozen.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
	"linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>
Subject: Re: [PATCH net-next v27 13/15] dt-bindings: net: pcs: Document
 support for Airoha Ethernet PCS
Message-ID: <60bc3a0e-715e-4d63-bbb3-1e7cc2c537db@lunn.ch>
References: <20261222-phylink-generic-pcs-v27-0-b8ad23a7bcc1@gmail.com>
 <20261222-phylink-generic-pcs-v27-13-b8ad23a7bcc1@gmail.com>
 <20261224123049.34460-1-john@morkel.me>
 <010101a2a8092d0e-ca6b6bf7-5ef2-4631-ae37-4140a04f1321-000000@us-west-2.amazonses.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <010101a2a8092d0e-ca6b6bf7-5ef2-4631-ae37-4140a04f1321-000000@us-west-2.amazonses.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_062728_436695_0109EE76 
X-CRM114-Status: GOOD (  13.38  )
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
X-Spam-Status: No, score=-5.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 24, 2026 at 12:31:43PM +0000, John Morkel wrote:
> Hi Christian
> 
> Thanks for your work on this. I'm working on an out-of-tree GPON
> driver for the AN7581 in my Quantum Fiber Q1000K. It uses the same
> SerDes as your pcs-pon instance.
> 
> > +additionalProperties: false
> 
> 1) Could airoha,an7581-pcs-pon leave out the "mac" reset?
> 
> 14/15 requests "mac" and "phy" as optional exclusive resets, but
> the binding doesn't allow them. This also came up during review
> of v22 [1].
> 
> OpenWrt's an7581.dtsi sets "mac" to EN7581_XPON_MAC_RST for pcs-pon.

You don't need to worry too much about what OpenWRTs .dtsi file
has. Before such a file gets merged to mainline, it will need to pass
mainline quality standards, which might result in changes. So we don't
worry about forward/backward compatibility with out of tree DT files.

Also, in theory, out of tree drivers do exist, but for mainline we
don't care about them, or take any account of them. Only once merged
into mainline does backward/forward compatibility kick in.

     Andrew

