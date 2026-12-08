Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EA08606A32D
	for <linux-mediatek@archiver.kernel.org>; Tue,  8 Dec 2026 01:46:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gm8F7wMC;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UJp5spPG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:To:From:Subject
	:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:Cc:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yDCIsqxm0dFBJgX8KMnOntOdsnt3hW48dsR0LG8PzQA=; b=gm8F7wMCO/Wlid7XNzWoECRD09
	E4WWSs76OY8a9oZDw5mFcWRiHsYjmWmHPbDIKfKydLEyPJlWyIiCzUhYRnSmvactw/WN8fFywKIM/
	3claIVQhZDdP/h443PE/ig50DK+WCAarOfH8DwuiC/svJ5TT37yRhBlnWSziI4BauvvVhKn0RWwl8
	iov8PThNkgzA7gCeACwA1m1ck2Yn4z3WKjLcEZ+5eHgj23rOZlPiavU55sWKfyxGgEDb9Bo/k3NV0
	Gbis0kVJZtJtEbxJrd71oy3475FuWgtZ4Y3yaux8O4u9PHsjTFFyuJTflTS0ukBRaKrL7V3kfrlLl
	j3VljSWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xakI7-00000007wHz-3bcI;
	Tue, 08 Dec 2026 01:46:51 +0000
Received: from mail-qv1-xf47.google.com ([2607:f8b0:4864:20::f47])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xakI3-00000007wH9-2Rrz
	for linux-mediatek@lists.infradead.org;
	Tue, 08 Dec 2026 01:46:49 +0000
Received: by mail-qv1-xf47.google.com with SMTP id 6a1803df08f44-92109408212so73320196d6.1
        for <linux-mediatek@lists.infradead.org>; Mon, 07 Dec 2026 17:46:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796694406; x=1797299206; darn=lists.infradead.org;
        h=content-type:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yDCIsqxm0dFBJgX8KMnOntOdsnt3hW48dsR0LG8PzQA=;
        b=UJp5spPGeIe2NshH4vnry8WDEQ0hQncxZmSowkJuEO10lnn+5vJgfD9PtAnHm1B6Jq
         M5p9Zq6dTy4V8ryueS8aeXxIdcnuXJ2qQf+mcTlU+HgDOSXchftWhrCh56nOuU6JfvUy
         SmLVVm55lwJfdBAIpgABkLbxtfEjr5mNHoLvock8UyM4E0s4yNuxRZTXkh5VRdmZ8n4i
         1jsUixtR2hqzL7AdAub6EqvoAgCURGAHya3//Du0cwMUDAXOVcs1sS/6jxTdDh4jtQYj
         805DIWxr1Vw7rSawbRCzj9dRtVqaS2qFl4iYbFy4117GzeNwL4Opdzuw/zXbbKZkSLk6
         cw5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796694406; x=1797299206;
        h=content-type:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yDCIsqxm0dFBJgX8KMnOntOdsnt3hW48dsR0LG8PzQA=;
        b=HLGYMw/Clzz5FSwVnYDWpA+/JHRBH1qM9dTIoDO/5XDR8Ll+eukD1bbq4ZNy2g7NpD
         2KGU1olnbeMx/rUE96dMT7S3wOh9icpOI2GpSRChuHY4hb7mXmT6fTy/dzwSkeguWrDl
         7Tsku8J6VkDL3ci3232d29GEmz+ng9yZVXLPamxQTkf1Sgec2N2rmzky+m+cT+4AGM/O
         htQpIzbOADLdODJajtpGllDsdOJtvxYgv/w6W92NEq2yswVmYZKd8hy+nFhhVr+wzFZy
         Moc9+d4/WDrY63vXH3F24nc1HKPuvcxiUnFxl6Ea2cq7sZF3mIWOCK/bLEptGECXFzGX
         tDAg==
X-Forwarded-Encrypted: i=1; AL+hErHBl86aBUH/tVL2mrJNMfh6XwKFDEqZgn2BU8FGO/o3C3IM8ZURCsBjzpVq1YnPavsxqUeD+oCpSiCaBnualw==@lists.infradead.org
X-Gm-Message-State: AB4q+uFtnQU9hnoyUAfT3Sb/dREVxpSjbDUxP4cGCaOsp2Aj6JfGhoVZ
	4/dZrsouEfmwuCdQXcv1b5tTN5iFL/eYhzHW/5mSeEMblbgqEKmqsdDWvoP07UTMSL9Ifwr95Lc
	wSA3sNAgGAQ==
X-Received: from qvbqz15.prod.google.com ([2002:a05:6214:406f:b0:920:f726:dc37])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:8592:10b0:921:f099:cc93
 with SMTP id 6a1803df08f44-921f099d4c7mr91490446d6.35.1796694405662; Mon, 07
 Dec 2026 17:46:45 -0800 (PST)
Date: Mon, 07 Dec 2026 20:46:45 -0500
In-Reply-To: <20261129230558.612526-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261129230558.612526-1-ansuelsmth@gmail.com>
Message-ID: <willemb.53e17db4a3b1@google.com>
Subject: Re: [PATCH net-next v23 00/15] net: pcs: Introduce support for fwnode PCS
From: Willem de Bruijn <willemb@google.com>
To: Christian Marangi <ansuelsmth@gmail.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, Heiner Kallweit <hkallweit1@gmail.com>, 
	Russell King <linux@armlinux.org.uk>, Maxime Chevallier <maxime.chevallier@bootlin.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, 
	"Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>, netdev@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, llvm@lists.linux.dev
Content-Type: text/plain; charset="utf-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_174647_668918_859DB74A 
X-CRM114-Status: GOOD (  39.37  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_IN_DEF_DKIM_WL autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Christian Marangi wrote:
> This series introduce a most awaited feature that is correctly
> provide PCS with fwnode without having to use specific export symbol
> and additional handling of PCS in phylink.
> 
> At times there were 2 different implementation (this and the one
> from Sean) but Sean agreed that this can be picked and used in favor
> of his implementation as long as his case with race condition is
> correctly handled.
> 
> ---
> First the PCS fwnode:
> 
> The concept is to implement a producer-consumer API similar to other
> subsystem like clock or PHY.
> 
> That seems to be the best solution to the problem as PCS driver needs
> to be detached from phylink and implement a simple way to provide a
> PCS while maintaining support for probe defer or driver removal.
> 
> To keep the implementation simple, the PCS driver devs needs some
> collaboration to correctly implement this. This is O.K. as helper
> to correctly implement this are provided hence it's really a matter
> of following a pattern to correct follow removal of a PCS driver.
> 
> A PCS provider have to implement and call fwnode_pcs_add_provider() in
> probe function and define an xlate function to define how the PCS
> should be provided based on the requested interface and phandle spec
> defined in fwnode (based on the #pcs-cells)
> 
> fwnode_pcs_get() is provided to provide a specific PCS declared in
> fwnode at index.
> 
> A simple xlate function is provided for simple single PCS
> implementation, fwnode_pcs_simple_xlate.
> 
> A PCS provider on driver removal must call fwnode_pcs_del_provider()
> to delete itself as a provider.
> 
> ---
> Second PCS handling in phylink:
> 
> We have the PCS problem for the only reason that in initial
> implementation, we permitted way too much flexibility to MAC driver
> and things started to deviate. At times we couldn't think SoC
> would start to put PCS outside the MAC hence it was OK to assume
> they would live in the same driver. With the introduction of
> 10g in more consumer devices, we are observing a rapid growth
> of this pattern with multiple PCS external to MAC.
> 
> To put a stop on this, the only solution is to give back to phylink
> control on PCS handling and enforce more robust supported interface
> definition from both MAC and PCS side.
> 
> This series introduce handling of PCS in phylink and try to deprecate
> .mac_select_pcs.
> 
> Phylink now might contain a linked list of available PCS and
> those will be used for PCS selection on phylink_major_config.
> 
> MAC driver needs to define pcs_interfaces mask in phylink_config
> for every interface that needs a dedicated PCS.
> 
> These PCS needs to be provided to phylink at phylink_create time
> by setting the .fill_available_pcs and .num_possible_pcs in phylink_config.
> Helpers to parse PCS from fwnode are provided
> fwnode_phylink_pcs_count() that will return the count of PCS entries
> described in the firmware node and fwnode_phylink_pcs_parse() that will
> fill a preallocated array of PCS pointer with the actual available PCS
> (ignoring the one that still needs to be probed).
> 
> phylink_create() will fill the internal PCS list with the passed
> array of PCS. phylink_major_config and other user of .mac_select_pcs
> are adapted to make use of this new PCS list.
> 
> The supported interface value is also moved internally to phylink
> struct. This is to handle late removal and addition of PCS.
> (the bonus effect to this is giving phylink a clear idea of what
> is actually supported by the MAC and his constraint with PCS)
> 
> The supported interface mask in phylink is done by OR the
> supported_interfaces in phylink_config with every PCS in PCS list.
> 
> PCS removal is supported by forcing a mac_config, refresh the
> supported interfaces and run a phy_resolve().
> 
> PCS late addition is supported by introducing a global notifier
> for PCS provider. If a phylink have the pcs_interfaces mask not
> zero, it's registered to this notifier.
> 
> PCS provider will emit a global PCS add event to signal any
> interface that a new PCS might be available.
> 
> The function will then check if the PCS is related to the MAC
> fwnode and add it accordingly.
> 
> A user for this new implementation is provided as an Airoha PCS
> driver. This was also tested downstream with the IPQ95xx QCOM SoC
> and with the help of Daniel also on the various Mediatek MT7988
> SoC with both SFP cage implementation and DSA attached.
> 
> Lots of tests were done with driver unbind/bind and with interface
> up/down also by adding print to make sure major_config_fail gets
> correctly triggered and reset once the PCS comes back.
> 
> The dedicated commits have longer description on the implementation
> so it's suggested to also check there for additional info.
> 
> It's worth to mention that OpenWrt is currently using this on
> Mediatek SoC and QCOM ipq807x/ipq60xx/ipq50xx and Airoha are
> already ported in staging tree for testing.
> 
> Also realtek is using this and proved to correctly work.
> 
> ---
> Due to the introduction of Sashiko and the introduction of
> the notifier, a major reorg of the different scenario and capabilities
> parsing was needed. This is to make the bot happy (in theory, but
> it never is) and try to improve the state of the code by
> moving the capabilitis parsing to a centralized place trying to
> address all the scenario in one place.

Please address or respond to the high and medium sashiko findings.

