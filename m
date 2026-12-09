Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB751606A338
	for <linux-mediatek@archiver.kernel.org>; Wed,  9 Dec 2026 08:22:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yXA97gWA;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eqz3mO0O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:References:In-Reply-To:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=D622I9vHNBO3+w4fC+eYXm6504c+SrKsqm2M2UR4s4o=; b=yXA97gWAt7FlKKp3zGY7LmZZbR
	LsB8a3kn1ZNMxiQhKeOGIpB6UAkM+nTS4kgdya5szEH91JhTGXRsARFMudahDXmsrOpeF/bG2Zdv8
	M2kkbqJDm9/p7dL6Fjxx+4/YQH9BAhdEC8Ez4R4Rqq2pKWVhbEkfvuSxDsIqpHxOEGF+EiqJ4b/F8
	m6BmP67/0J+FXIbdwg7Ra11ITtyaes2J+fZV1B+C3Yql9NY9K24O5KNIO+WyzS1XJ0OOGtELiQcsR
	LUVeIDlIxAkAZN6eZBlvGVnhWuxERxsj+TLvLHD9NFBgO4u2v03frNOTTSxjo41pUn63aBanitTse
	4lA0p7Rw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCwM-0000000BDLE-1ku8;
	Wed, 09 Dec 2026 08:22:18 +0000
Received: from mail-yw1-x112c.google.com ([2607:f8b0:4864:20::112c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCux-0000000BD7G-14K8
	for linux-mediatek@lists.infradead.org;
	Wed, 09 Dec 2026 08:21:19 +0000
Received: by mail-yw1-x112c.google.com with SMTP id 00721157ae682-8b2d14968c9so3557137b3.0
        for <linux-mediatek@lists.infradead.org>; Wed, 09 Dec 2026 00:20:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796804450; cv=none;
        d=google.com; s=arc-20260327;
        b=hrlkoTj4z676B82phBWS2GDoCn6mVd9pQPS261JOb91RGYOEJPV52iC3Gd9snUq9ob
         Zidm6ZxJxABCq8nHyYrTCX2g//eNWCvl81QASjBw3LVHZCAY6KAekZUHzVuYeQCW1y+z
         Za6wE6EFKf3nLdjmg477B1hyzBJMqjQSXZhucVYj+rpxASGkxRhZG04i0riBshEli0yZ
         vKooto9Vxn0YtY1tG8tLoeUDnmgNZG63ZRtYzUoFdRmLkC72yvc1EaWc/lFNHOdxlZ62
         axQ3wOr0FtuhbNhQxvU2Lb2KG/1iBOf/ZNSTwCKDZweEhKwwYC7SUADWF39BO6fk8FZq
         LFjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=D622I9vHNBO3+w4fC+eYXm6504c+SrKsqm2M2UR4s4o=;
        fh=NenjbrFOX7GQFTgP8ccx3dMyB6xfmXaAeqn679ZR8vI=;
        b=KD4jty6s5pM55n184RMqtdMmP/HFoHPij1Xdx3jPQbqWxR2qTewuMMvAv8wEa2ztle
         bBkGNBX7/ohOHpEDvUDC/31HFDxObhbm/aZjD5q49ED2SgOTReFB64EPFTD3X0LUxMZ9
         eFhHWLulNQOqePWqhC8yQvII/wRxBkNinrJJ8rG6UUkKvQ/sFEWIp+vwrTB35jkpLmRB
         IVRUzuughW5wUR9shSRanKe8q5Lg1hDmVa2yN6YJmJOGWwX5C3fbMee/DY3z31yuh64G
         jw1FnEC1mClBzU7JRnIQ9YcvGOgmyyr6PXq6hgHTtuOWYXLCgq/WIi4Cxan+LjK3n5EX
         7lqQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796804450; x=1797409250; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=D622I9vHNBO3+w4fC+eYXm6504c+SrKsqm2M2UR4s4o=;
        b=Eqz3mO0OCbBDRv3Se056KeG0cG8lLOHXtVTw8ryQl872ADNOwhARleaa6IlwJfLz1R
         YTsu1frmqGaF0OinTqOnl9Hsrdm/ngNPDsjIgEL1S89+ulxJxzwrjZrEWUt+MZT6C7nz
         xdixVZPszOB0R7ADz/kbxykcGlATWbfR08FtOwHUl6/D1cMCRa8OZ/jtir6JqoufTgFu
         EAq2ssXbG++fIBudvpHwonaNVPqVIEBtpBxzFN7X0xZvnrFwx4Pc8gZ9Y6ySGxMvikhi
         YDMxGRiocch+Et2eSmeikL9sMym6cQd8OV46KhpuoiAiWCL956kCrZ5aL5nUPJdAr7uA
         0HTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796804450; x=1797409250;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=D622I9vHNBO3+w4fC+eYXm6504c+SrKsqm2M2UR4s4o=;
        b=ji/aQA7Bv0dO/9PhgHw4ESZKurH/KaPlbYWFRtFurzwTPw0dUKbNEEfPPGZqhlDdV+
         CYd96NphdUfnHNrOffWOvS29gs665eIqLddLxjR5Mt+u9hQD7Z93LkmLhu0HMjapLbXZ
         Pq/j0UUrxTPAfbuz6HrxaSaBeRDc4O9NfzGJ52SCCXNUx0xn5SL5TP5YCSoIvDtTQ2nh
         cPgIYkzhzUissLTfznhUOatnxGYlkVHshMsHNGhPoaFp6hC8u3x8Clim2WJtcjPFWneo
         ebAZV2gXJdved7Nwq2EfBAswEd/vlb1vAEEZ7FdgZ9ZSXqSWnBN4wFxzXujBKZkk0d+F
         bQlQ==
X-Forwarded-Encrypted: i=1; AL+hErHIiKx2da8E4YQJOCabmpG96jOwy50XUu6yrluL5TpjDaNnczgJusyyTFjPOdUiIn8Zlx1Rf9ziQ0Zpyobk3Q==@lists.infradead.org
X-Gm-Message-State: APuU4Z8dcbRDnehAMKLy44bT0j4n3n0k9RtsCjeTKh3Zaq3HTV7SUP+I
	Y6q5KGsTmAsOrA+/fXhHLrO5W1M10mMUi6Z/ni7ZNx3vi2262/WlrsERPLazhhUE8sjTKZOBVOM
	9zBoIEq1NqWPJfS/PEkuVoE6JPyf6hNQ=
X-Gm-Gg: AZFdTZeXxCYJKZGV1OIR5nZTSwZW9BSyJCQhrrR6RHvrs9ecV9qzGYP+QNq+IxAsaGD
	aR/40b007qQqyF3GEqPr1N4W4+voV/KTQ2IWhawmsPj15gFipPO+RaRuCygl/VA6jSp/Mqr8IT6
	/1meufja4Bstjh3TN9/WLevZl85XV+4hKTH3LQCaI1/ZWoTkAtF/L1aw82C6bnAKgNxbx0twSaK
	RFyWYvEtJBm2jVHMyBTcXacN5qZ6PR/9Aw4ylLSCjOvfQyf+e17HETrVadb2+ngvnTM6BlJdjW8
	JjlmYxndi60L8BCM6cE65rk8dlF0xJCtHVF53g4CfHOKDVak18Dw2SJPk1b7skiQ34Bl16mTrej
	UFw3KIThNhf9O7Ot4milvtyeJRlHE93aV0kMOrCshqpRjmCm1wC5LOBnbmWqPjrDOE9H7U6LVuy
	v/5rkSYkXv096WJUFXvcGwDlAJaMP92K2CuMQv2d0mCLRRfb7MIO2ZYcyEsvrDmq1a5EThA+WFb
	xrBkhnWeiTcypPa4w==
X-Received: by 2002:a05:690e:1304:b0:672:99e0:ebf2 with SMTP id
 956f58d0204a3-6802db9b8cdmr674770d50.138.1796804449688; Wed, 09 Dec 2026
 00:20:49 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 9 Dec 2026 03:20:47 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 8 Dec 2026 23:44:16 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <dd5e9271-138c-4478-9bee-44bcc75ae592@lunn.ch>
References: <20261208-mt7620-dsa-rfc-draft-20261208-v1-0-e0ae0c27901b@gmail.com>
 <20261208-mt7620-dsa-rfc-draft-20261208-v1-1-e0ae0c27901b@gmail.com> <dd5e9271-138c-4478-9bee-44bcc75ae592@lunn.ch>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Wed, 9 Dec 2026 03:20:47 -0500
X-Gm-Features: Aa3M54rcTcM9Ylo_T_yjPBeQI5girr2KO-AeO2P2Dh5qsIgpi-O8-eoVHd8Qh5s
Message-ID: <CAKb52UTBguhB8QDtfjTD2DKkGE7V34N0tK=YYDAaMHoWDds4ZQ@mail.gmail.com>
Subject: Re: [PATCH RFC net-next 1/8] net: phy: add a driver for the MT7620
 embedded PHYs
To: Andrew Lunn <andrew@lunn.ch>
Cc: Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Daniel Golle <daniel@makrotopia.org>, Qingfang Deng <dqfext@gmail.com>, 
	SkyLake Huang <SkyLake.Huang@mediatek.com>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Vladimir Oltean <olteanv@gmail.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	"Chester A. Unal" <chester.a.unal@arinc9.com>, Felix Fietkau <nbd@nbd.name>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	=?UTF-8?B?QXLEsW7DpyDDnE5BTA==?= <arinc.unal@arinc9.com>, 
	Landen Chao <Landen.Chao@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, linux-kernel@vger.kernel.org, 
	netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_002100_645824_331185A3 
X-CRM114-Status: GOOD (  23.47  )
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
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andrew,

> Normally, we would not hard code knowledge like that here.

I've removed the address check from probe. The five per-port analog
settings are still indexed by MDIO address, so config_init checks the
table bounds before touching any registers. An address with no known
setting returns -EINVAL. This leaves discovery to MDIO and avoids
applying another port's calibration to a PHY described incorrectly in DT.

The tuning tables are now at file scope, and the Kconfig entry is sorted
by its prompt in the MediaTek directory.

Thanks,
Gleb


On Wed, 09 Dec 2026 01:19:59 +0100, Andrew Lunn <andrew@lunn.ch> wrote:
> >  MEDIATEK I2C CONTROLLER DRIVER
> > diff --git a/drivers/net/phy/Kconfig b/drivers/net/phy/Kconfig
> > index 30e9d22c8d1a..c52a25c98993 100644
> > --- a/drivers/net/phy/Kconfig
> > +++ b/drivers/net/phy/Kconfig
> > @@ -366,6 +366,16 @@ config MOTORCOMM_PHY
> >  	  Currently supports YT85xx Gigabit Ethernet PHYs, YT861x PHYs
> >  	  integrated in YT921x switches, and YT8821 2.5Gbps PHYs.
> >
> > +config MT7620_EPHY
> > +	tristate "MediaTek MT7620 Fast Ethernet PHYs"
>
> When you move this into the mediatek directory, watch out for the
> sorting. It should be based on the tristate string.
>
> > +static int mt7620_ephy_init_shared(struct phy_device *phydev)
> > +{
> > +	static const struct {
> > +		u16 page;
> > +		u8 reg;
> > +		u16 bga;
> > +		u16 qfn;
> > +	} tuning[] = {
>
> Strictly speaking, this break reverse Christmas tree.  You might want
> to move the table out of the function.
>
> > +static int mt7620_ephy_probe(struct phy_device *phydev)
> > +{
> > +	const struct soc_device_attribute *soc;
> > +	struct mt7620_ephy_shared *shared;
> > +	int ret;
> > +
> > +	/* The integrated MDIO bus uses the hardware's base address zero. */
> > +	if (phydev->mdio.addr >= MT7620_PHY_COUNT)
> > +		return -EINVAL;
>
> Normally, we would not hard code knowledge like that here. If probe
> has been reached then one of two things have happened:
>
> ID registers are address 2 and 3 have been read, and match this device
> driver. That means there really is hardware here which this driver can
> drive.
>
> There is a node in DT, with the compatible set to indicate this
> driver. Now, that node could well be wrong, and all reads which this
> driver does will return 0xffff. Bad things will happen eventually.
>
> We might put checks in the MDIO bus driver. That is a step closer to
> the switch, and it allows the PHY driver to be reused by a number of
> different switches which might have different numbers of PHYs.
>
> 	Andrew

