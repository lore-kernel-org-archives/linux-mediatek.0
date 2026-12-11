Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B7C6606A325
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 15:21:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DjsuT9R1;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=A+2YI/X8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CCu+PyrKhBpgq1NZe1asSCbz8U2L4Xrwv+G1dO+IN3g=; b=DjsuT9R16SgPcjzD1R03hpphll
	GyJyQqAvJGAkXVYfrSczmsbIDC1Hczb9BjHg43IBHjVbxMhtpxYvGNJvFfKBC/q3Zji/hw844A044
	YMHh4lO7DVLwef30bfzepk+XriyW8iTJswqWCH5vtG+H8eQ5+lU+NpDskvYw9CSDU1bUYBXjXjaum
	96iYRX/Q0tKzTNh4nitvDpWo6SRCUfciSeqe09xRRBQ8fG3Na5j/THOrnph1nJqcG5IbkTUw9l2b7
	L54aqVYfojSzReLeT7OzqTWxdHYDnmWR7WMTjMKOgVe6rAlmqM4HR3wBuXV/zUJGz0BWq8g7AdE8H
	iQNFG7pw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2RM-000000018kv-46wD;
	Fri, 11 Dec 2026 15:21:44 +0000
Received: from vps0.lunn.ch ([156.67.10.101])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc2RK-000000018j7-1dxA;
	Fri, 11 Dec 2026 15:21:43 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=CCu+PyrKhBpgq1NZe1asSCbz8U2L4Xrwv+G1dO+IN3g=; b=A+2YI/X8b0I6Eje2ajcdN00+sc
	rIgVw/9wycfNyMGdLdMPZM3ShMBdNTKPa79PxY3+o/urVTKI2tB5CSDt8iRflR2sJUaArL3EqnuFm
	rnV4qwjuFnCoNJHa5cGW27FsXD7xA+y/z8RZ56EQzwjEfkLem9VXslueZvJnaltTlr2M=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xc2Qy-004cq9-Fj; Fri, 11 Dec 2026 16:21:20 +0100
Date: Fri, 11 Dec 2026 16:21:20 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Chukun Pan <amadeus@jmu.edu.cn>
Cc: SkyLake.Huang@mediatek.com, daniel@makrotopia.org, davem@davemloft.net,
	dqfext@gmail.com, edumazet@kernel.org, hkallweit1@gmail.com,
	kuba@kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org,
	netdev@vger.kernel.org, pabeni@redhat.com
Subject: Re: [PATCH net] net: phy: mtk-2p5ge: silent LED error in no pinctrl
Message-ID: <b12b4174-34b5-4e6a-a4a5-2f29e2ff53f5@lunn.ch>
References: <2e6d45c3-7d5b-4f89-a69d-a1238e9ab733@lunn.ch>
 <20261211065050.742459-1-amadeus@jmu.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211065050.742459-1-amadeus@jmu.edu.cn>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_072142_431372_B95FB414 
X-CRM114-Status: GOOD (  11.92  )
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

On Fri, Dec 11, 2026 at 02:50:50PM +0800, Chukun Pan wrote:
> Hi,
> 
> > Doesn't this mean the DT blob is broken, declaring an LED without
> > matching pinctl. So we do want the error, so that the broken DT blob
> > gets fixed.
> 
> Conversely, if the LED pinctrl is not declared in the DT's phy node,
> this error will occur [1]. So this error should be ignored when there
> is no LED.

If there is no LED, there should not be an entry for it in DT. If
there is no entry for it, why is the pinctrl being selected?

As i said, something is wrong:

1) The LED is listed in DT, even though it does not exist. DT broken

2) The driver is ignoring DT, trying to select pinctrl for an LED
   which does not exist. The driver is broken.

The warning you are seeing appears to be a symptom, not a
cause. Please fix the cause.

       Andrew

