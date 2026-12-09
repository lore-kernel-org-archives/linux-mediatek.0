Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF89A606A338
	for <linux-mediatek@archiver.kernel.org>; Wed,  9 Dec 2026 08:22:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Qw+k61nF;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T4rsWkFf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:References:In-Reply-To:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rneGAcRE7lzlygBV4bHx4/nOH9MzIBs8xNuG12LXhUY=; b=Qw+k61nFTayIHOyqfSVQBheS7Y
	hN7VMfB2YKexEQmWeyJ1bUmBhBdSLqfPD9RREqiaozFfP0fNoPwWp4HC//PnX7wPbQG7MnbXub7TR
	G1SjDCQv6CfrzygSFCXQrLPXV4fRswRZ9Zo3sOKL4ch2/NxLAbibSHlmwIyc3HmSI15nhggNc7PE2
	V3bO7oAC63A8lzRUquoOYzoewlAvKJfLR18NEgqlUdG+ihNtphMGR2LcuCdex890Be3HUQ+AAfK2D
	QRNhIg35vejOlw+b1ywAcdpsEKf2JYG7sMT4boeiokopvwFIaevmcLsytkqW46ka9rn1jGjvgupDS
	K+HZb0VQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCvP-0000000BDFW-42Mt;
	Wed, 09 Dec 2026 08:22:17 +0000
Received: from mail-yx1-xb12c.google.com ([2607:f8b0:4864:20::b12c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCuy-0000000BD7L-2Aeb
	for linux-mediatek@lists.infradead.org;
	Wed, 09 Dec 2026 08:21:18 +0000
Received: by mail-yx1-xb12c.google.com with SMTP id 956f58d0204a3-675617e81f9so636967d50.3
        for <linux-mediatek@lists.infradead.org>; Wed, 09 Dec 2026 00:20:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796804451; cv=none;
        d=google.com; s=arc-20260327;
        b=YZLWWuaQyjoL2IlL0F8hpU98jmeJP81uzWfghK88j+CRHS20JEUCWjZvdkEq77cbyG
         P89yAiEhye/GPTPB5EhpIzsPWAUO6VyH418OKnXAea/GPO3ONZsFLNVyKuakiUpwFCWS
         GKaKmP5qC8CANv0ho2sG4nPPreVdiAWB8gT3rTDwt8keCtRFcz1cqezwU/3qJ8KBnQTD
         bEf7ucq/CojYFe46hwvHwJCwxcwe+yy/PDqh0/TLxDdDL+gmS5Dv0ad1f2YIrMxO9MoA
         41BizZ6Th0Me4JYwcaACjlcTjnxuXy5LNhNJgW/t0vEX/Jc6nr/lPQyQY6ZkQ6rbFmrJ
         pEUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=rneGAcRE7lzlygBV4bHx4/nOH9MzIBs8xNuG12LXhUY=;
        fh=DuVS/eZd+G51adpJio25PL6JF5HDTmR+sNGbILYHTXc=;
        b=j/GtYRUScps+JA06TgTflKTm4tsC2PgRc2zIps23knK4akgDvIm/050a6GC52mLOow
         ZfAWW7bhU5NfTse021Pi0LV+J0/nVwVKNSROzPqCKHxGd4DTQvLcqIg08BdE9O0zRRon
         Y6lfiFHJjBxtoKINgzR98JRSUJPHjWoj3QVxASGRtnpKdh0G/UzzIDcu2R3aFdstuExa
         yQLBHlzYQ/D0cet7866h/MHO7qeoasNU6UhjMDIgqjz6T/5lTjcD58Dbe/oCcAPi44iU
         cTGETua/3N/QMpaO539rZnvNB7ImmrX3obqK563UUgwxJdR7/oZ8cnMIuD3pei/d0cRq
         ZCNw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796804451; x=1797409251; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rneGAcRE7lzlygBV4bHx4/nOH9MzIBs8xNuG12LXhUY=;
        b=T4rsWkFfQ0rypR/PQk+J14wPpW800dRApDYBLiMPPCyweNb8p3izkPA8s+i/cgrKLi
         8xYMBWx2i9Bh50HdO47hSW2Y4qCCU2E5HrnkZSjzUIWH+PnDs/dJALXCNgW2W7N32Y4J
         Xbtmerkx/oTNNyIZkIZIV8H4G/3fzlLPgcG6ar7BORYhopL4+MkmzYdNq9FE/0IQWEb1
         n7YGlX7F44nNG6UmW0ng8bGCGCRWrFjUp0O4co3ecvofwJBzatv3ZoY87Kg7k6mRhmrA
         Fndn5mcughr59xiTmE+Q0tC67gB4gQTS0deNbnMlT1XnbZ9g9PcyW4JtpngWo/8HP9sq
         UOdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796804451; x=1797409251;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rneGAcRE7lzlygBV4bHx4/nOH9MzIBs8xNuG12LXhUY=;
        b=JW9Mfz8bBY1SqwoAwgp8TNpqWGfeMQBrRVMEyX5Qcd3xl5dm2C8l/6uTzEF/Bo1mly
         C9hC6z2lq7G9S2FJyqcHXmFVqw2YR9Nvs0Fbu8a3WIrAR8CY6qg0THBj35D8aBL+L0lx
         2yJIZ7UOTT0zjEW4U/3zBCvAsivu4WItzfT3NN7lKGOfAgZ72H198uHntatrMSOT8Ozo
         cyZP11Ck22lFbyBC5tE3EXGCxYeiMmriglTnBr3Hx6nlOwGcGCXm/TtBGsMbpmFhloMw
         Rgzyzzphqh6hctetbu4StglLLFtrRfxk9oyxSyRTm79vJFIuYlA9Hbh6cmHLuoANCIIx
         sOIA==
X-Forwarded-Encrypted: i=1; AL+hErEwCnqXwPbMzX+9DdKyJS7povBhHGOdctqh4VPJXNkaN8HXKocmrYJLdsSyiocvUOzFih4AKX0CUZ/fWhrDkQ==@lists.infradead.org
X-Gm-Message-State: APuU4Z8H9oLD8lJAIxXIHWr7MRNRJQWkXLVh5i8/9AW4tZ+QnGHpPm+U
	hHk0R+XcSdqeIAtKic5eJPGXeWEdxfOtCzl+uhwv8qzdsKg4K5t55IEGuBzu6yfxOQDZmPP+S4G
	QMTs1PWfYomdmxXTuPUkTupCA3SJzPvg=
X-Gm-Gg: AZFdTZf7CGwQSjSGKl7WZ9e+L/U/ro6wv5HYw+Nj9wakdraVgjP/cZsUulPfPIH5ap2
	wEjOy4HGujVu1KVs+RdE+LQhVfKPLhfDx45emL/bGR8SeatNsM2FMw8r8YYqfzUI6NXPiMYvz/C
	wOqnKeWrgNx6Fyv9rdzXpJzw7nl7nqWwSA8XiWQkUw7kNs/DZK5ohfMYxRLgGPV4MkZVZyZC7nR
	/Usa6AIY5cpGj6rZwoP22kWTEQRdAGq07eG6SNLkeTOZEI8xsioH0TnkcOUTKUk0DTv2GgJLA2J
	sutUxTgfI3NWtc9xgZ5+2yjz3w03PIHlurwit84jH49aXrNIqJtloXjQyNRPnsJK0ULcsaSmkf4
	s106BHuSEZSDOeYkUQeuW95erSKIBk1OuX7b+MZDc5AKUc3RQWn9lNYtzTw9TbH1a94OZxxvPZj
	IJYSRxc1G5Q4Y9DBT4TW148w4Wo7T0LeYwhmn/C5NvNPkJ9T6+Uz1CdFphgQe6x79WOMgS7W1CW
	APDejF4YWy2gpQzrpFBvPHFRCEQJU22VK1Kq60=
X-Received: by 2002:a05:690e:12c4:b0:680:2e6f:13ed with SMTP id
 956f58d0204a3-6802e6f16c4mr779984d50.26.1796804451444; Wed, 09 Dec 2026
 00:20:51 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 9 Dec 2026 00:20:49 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 9 Dec 2026 02:44:17 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <3418c0f3-665a-4b00-9768-0dd1693f0bbe@lunn.ch>
References: <20261208-mt7620-dsa-rfc-draft-20261208-v1-0-e0ae0c27901b@gmail.com>
 <20261208-mt7620-dsa-rfc-draft-20261208-v1-2-e0ae0c27901b@gmail.com> <3418c0f3-665a-4b00-9768-0dd1693f0bbe@lunn.ch>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Wed, 9 Dec 2026 00:20:49 -0800
X-Gm-Features: Aa3M54qjAoNfjlpYkaOqqq2W7UKma1e9VJWi6YUVa_UeDUhjX-MfZwz2aDSHtk0
Message-ID: <CAKb52UTTt-AgMh4U_WrAdQ0Mc20a6Xj8OFBQAhC29uxx8HXT1w@mail.gmail.com>
Subject: Re: [PATCH RFC net-next 2/8] net: dsa: add a tagger for MediaTek DMA
 descriptor metadata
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
X-CRM114-CacheID: sfid-20261209_002100_702480_07707426 
X-CRM114-Status: GOOD (  14.17  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andrew,

> If there was another MediaTek switch which needs to use OOB data, can it
> be incorperated into this tagger?

Yes, if its conduit can express the port as a DSA user-port number on
switch 0. On TX the tagger puts that number in METADATA_HW_PORT_MUX.
The conduit encodes it in the descriptor. On RX the conduit decodes the
source port, and the DSA core calls dsa_conduit_find_user(dev, 0, port).
The descriptor layouts themselves can therefore differ.

The metadata has no switch index, queue or trap reason. A switch that
needs one of those would need additional information. MT7620 is the
only implementation I've tested. I've documented the switch-0 constraint
in the Kconfig help and commit message for v2.

Thanks,
Gleb


On Wed, 09 Dec 2026 01:23:58 +0100, Andrew Lunn <andrew@lunn.ch> wrote:
> > +config NET_DSA_TAG_MTK_OOB
> > +	tristate "Tag driver for MediaTek descriptor metadata"
> > +	help
> > +	  Say Y or M if you want to enable support for MediaTek switches
> > +	  whose frame engine selects the destination port in the transmit
> > +	  descriptor and reports the source port in the receive descriptor.
>
> I've not looked at this in too much detail, but how generic is it? If
> there was another MediaTek switch which needs to use OOB data, can it
> be incorperated into this tagger? Or are we going to get into a naming
> mess?
>
> 	Andrew

