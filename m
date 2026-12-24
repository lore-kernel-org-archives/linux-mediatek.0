Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7D02606A31A
	for <linux-mediatek@archiver.kernel.org>; Thu, 24 Dec 2026 16:03:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=muVRyPpu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=VYfizVPd;
	dkim=pass (1024-bit key, unprotected) header.d=morkel.me header.i=@morkel.me header.a=rsa-sha256 header.s=7oifpgmfn7jta425joldfbiugvoaoocy header.b=FQ0pKTFQ;
	dkim=neutral header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=FTYUS8wF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-ID:References:
	In-Reply-To:Content-Transfer-Encoding:Content-Type:Mime-Version:Date:Cc:To:
	From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=JCtt1X64Ku3wrBabfTh/snQ6Az0ZRsXi5qR2SPqKPi8=; b=muVRyPpuaVHEfz
	o8HXJ1Pr7v5W6RXY7UHMeetouJumIYzsYW005xEvMMYNRLG3jWQepnJgpdl8fY7B3B4i1D93rpFwd
	sZFBFnSb9N2xUUwiyd/Z6YO//m58ILA/+yS/sIf+EgOfXUyBo6h1qBHIpXTnQ/v+KPiTzpdyoBHYV
	CVrMt2P6KvlNgIZzbQcKivm4A3G78g72j6PKN2B7fB9JKqFue8yMUd+fuyULVlzwDHJFmF3I6/rLn
	9yA9s0V23kiWvdkcv6RVOS/6w5Lb916M4xngJzqvHfI4GfX7Kj+joX0n7jC7rOf9Xf8qpaKYqQs69
	mW1BbEEea5u040Ra4rSg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xglIN-0000000FQTL-2SnA;
	Thu, 24 Dec 2026 16:03:59 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xglIM-0000000FQSm-02Qw;
	Thu, 24 Dec 2026 16:03:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Message-ID:References:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:Mime-Version:Date:Cc:To:From:Subject:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=JCtt1X64Ku3wrBabfTh/snQ6Az0ZRsXi5qR2SPqKPi8=; b=VYfizVPdxfzktfp51wSch9g1nS
	KjpX4T4Jk9WCk5+/VUKtarxDuMPyX9ktTcgMuxhIJ1IVUOXin/LGahrmvABrojledxu6uzx+v6iT6
	eIDRAQhxXLyvdIDDHUCYZXloNnXBLPz/IdX77TWMbTvTZswr5/yQ5qjrAJD9yTWWMiuVZ8hSU4M/N
	tF4UtPIh3EPkiyXv3OQkcHxwjdfm62tVfcSLRRxWFX7GavKymuKYkWtscz5ERMPEiQ2X6Ru+wRzCn
	p3mTKuNBeMbgwZe2J449ZDddDGHTShenho7/1EHQRmyWLMnrIeY1j4aZ6QJF3f5Xm1iUPnpGwPPOp
	DxM2g6pg==;
Received: from a27-12.smtp-out.us-west-2.amazonses.com ([54.240.27.12])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xglIB-0000000D3UI-2Xqe;
	Thu, 24 Dec 2026 16:03:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=7oifpgmfn7jta425joldfbiugvoaoocy; d=morkel.me; t=1798128221;
	h=Subject:From:To:Cc:Date:Mime-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:References:Message-Id;
	bh=JCtt1X64Ku3wrBabfTh/snQ6Az0ZRsXi5qR2SPqKPi8=;
	b=FQ0pKTFQvSuZ3f3pHfPwmyQLWOZb8NGR1IXmAVJlX/Guk+9/pyJXavL5+xSKqjCU
	cz5RPUI/+L/lDoE76hBx2CDRISBck9qRU5PP+8hQxScWzNyKFuNx7kmYyA583tcEBES
	FwI6btMHT6iUzwdRJkU0LFndp9z/eZqoQ5ebyYjw=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798128221;
	h=Subject:From:To:Cc:Date:Mime-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:References:Message-Id:Feedback-ID;
	bh=JCtt1X64Ku3wrBabfTh/snQ6Az0ZRsXi5qR2SPqKPi8=;
	b=FTYUS8wF5uokBPnXjjP93LyHmuTVMGCHkWKz/qnJeHuPJTGDgtmjnkztUiCMpU0u
	haGn80b/fKh9Jd0PBA4BxbXgvt54FL99cew1d/1fvRqT1nSzYW6I96aAL5zCJFAq++u
	qujm9lmtHTYlmock0WaZ54SbGn/FLQ5wIDlmt60w=
Subject: Re: [PATCH net-next v27 13/15] dt-bindings: net: pcs: Document
 support for Airoha Ethernet PCS
From: =?UTF-8?Q?John_Morkel?= <john@morkel.me>
To: =?UTF-8?Q?Andrew_Lunn?= <andrew@lunn.ch>
Cc: =?UTF-8?Q?Christian_Marangi?= <ansuelsmth@gmail.com>, 
	=?UTF-8?Q?Russell_King?= <linux@armlinux.org.uk>, 
	=?UTF-8?Q?Heiner_Kallwe?= =?UTF-8?Q?it?= <hkallweit1@gmail.com>, 
	=?UTF-8?Q?David_S=2E_Miller?= <davem@davemloft.net>, 
	=?UTF-8?Q?Eric_Dumazet?= <edumazet@kernel.org>, 
	=?UTF-8?Q?Jakub_Kicinski?= <kuba@kernel.org>, 
	=?UTF-8?Q?Paolo_Abeni?= <pabeni@redhat.com>, 
	=?UTF-8?Q?Maxime_Chevallier?= <maxime.chevallier@bootlin.com>, 
	=?UTF-8?Q?Willem_de_Bruijn?= <willemb@google.com>, 
	=?UTF-8?Q?Simon_Horman?= <horms@kernel.org>, 
	=?UTF-8?Q?Rob_Herring?= <robh@kernel.org>, 
	=?UTF-8?Q?Krzysztof_Kozlowski?= <krzk+dt@kernel.org>, 
	=?UTF-8?Q?Conor_Dooley?= <conor+dt@kernel.org>, 
	=?UTF-8?Q?Philipp_Zabel?= <p.zabel@pengutronix.de>, 
	=?UTF-8?Q?Lorenzo_Bianconi?= <lorenzo@kernel.org>, 
	=?UTF-8?Q?John_Crispin?= <john@phrozen.org>, 
	=?UTF-8?Q?Andrew_Lunn?= <andrew+netdev@lunn.ch>, 
	=?UTF-8?Q?netdev=40vger=2Ekernel=2Eorg?= <netdev@vger.kernel.org>, 
	=?UTF-8?Q?linux-kernel=40vger=2Ekernel=2Eorg?= <linux-kernel@vger.kernel.org>, 
	=?UTF-8?Q?devicetree=40vger=2Ekernel=2Eorg?= <devicetree@vger.kernel.org>, 
	=?UTF-8?Q?linux-arm-kernel=40lists=2Einfradead=2Eorg?= <linux-arm-kernel@lists.infradead.org>, 
	=?UTF-8?Q?linux-mediatek=40lis?= =?UTF-8?Q?ts=2Einfradead=2Eorg?= <linux-mediatek@lists.infradead.org>
Date: Thu, 24 Dec 2026 16:03:41 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
In-Reply-To: <60bc3a0e-715e-4d63-bbb3-1e7cc2c537db@lunn.ch>
References: <20261222-phylink-generic-pcs-v27-0-b8ad23a7bcc1@gmail.com> 
 <20261222-phylink-generic-pcs-v27-13-b8ad23a7bcc1@gmail.com> 
 <010101a2a8092d0e-ca6b6bf7-5ef2-4631-ae37-4140a04f1321-000000@us-west-2.amazonses.com> 
 <60bc3a0e-715e-4d63-bbb3-1e7cc2c537db@lunn.ch> 
 <20261224160306.84177-1-john@morkel.me>
X-Mailer: Amazon WorkMail
Thread-Index: AQHdk8BXl/X7yc9JTB2Tza12vqtxJA==
Thread-Topic: [PATCH net-next v27 13/15] dt-bindings: net: pcs: Document
 support for Airoha Ethernet PCS
X-Original-Mailer: git-send-email 2.54.0
X-Wm-Sent-Timestamp: 1798128220
Message-ID: <010101a2a8cb3d67-5460a76e-2be3-4a94-9404-224d877d70b1-000000@us-west-2.amazonses.com>
Feedback-ID: ::1.us-west-2.An468LAV0jCjQDrDLvlZjeAthld7qrhZr+vow8irkvU=:AmazonSES
X-SES-Outgoing: 2026.12.24-54.240.27.12
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_160348_253207_935C404B 
X-CRM114-Status: UNSURE (   9.54  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.1 (/)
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 24, 2026 at 03:27:09PM +0100, Andrew Lunn wrote:
> Also, in theory, out of tree drivers do exist, but for mainline we
> don't care about them, or take any account of them. Only once merged
> into mainline does backward/forward compatibility kick in.

Hi Andrew

Understood. I'm happy to adapt my driver to whatever gets merged
into mainline.

I mentioned OpenWrt because that's where I saw the XPON MAC reset
assigned to the PCS. What I'm looking to establish is whether the
Ethernet modes on that port actually need to reset the XPON MAC.

John Crispin's net/pon RFC mentions that his first driver is for
the AN7581 PON MAC and depends on this series. That's what prompted
me to ask how the two would fit together.

John

