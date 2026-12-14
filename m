Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 994D3606A329
	for <linux-mediatek@archiver.kernel.org>; Mon, 14 Dec 2026 14:30:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sfAvedbv;
	dkim=pass (2048-bit key) header.d=microchip.com header.i=@microchip.com header.a=rsa-sha256 header.s=mchp header.b=F6ysmqKW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:CC:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iVkRzve9neMX9z5Ix2GhLb54AxP4Zuz37Gn+Okt0ypA=; b=sfAvedbvLG+k/avju6dVxl8g0E
	IJg2zSQ6fwUajNpHBHcKfivmYC88HBKlsgrK1AxHpCobAA1JN1wq883HQJzg9ZttJ9ic7UIdWfz2/
	7fQVEJCXxvHiQwkE2PcCOb9W2CqXSk8OuHSgZSEjzvDluz94BlrCWQbfj/cqOgkT+qFfJXZBaiRpS
	PArtaX0HQf0oMhBvGF7zNJvmolIsk+0e/S0ASynI/4g8Gd/gvEBG9mQvPl0JO4hD3TVBm8BPlzA9I
	YNq4OsEDl99OYleJxIMjRuppDQydDRs9M8D94ylTf8uVuNBLWkB5u4oSUA1AgdVoMc83i1Ic+JRyE
	Ltg0M5kg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd74s-00000007pQV-1Lqn;
	Mon, 14 Dec 2026 14:30:58 +0000
Received: from esa.microchip.iphmx.com ([68.232.153.233])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd74q-00000007pPd-0x5I;
	Mon, 14 Dec 2026 14:30:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=microchip.com; i=@microchip.com; q=dns/txt; s=mchp;
  t=1797258656; x=1828794656;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=s/mRwham3rltPah/6p72DHURqEeoOMc638BJfrt8wuA=;
  b=F6ysmqKWjYd7lcIN1mRC6mp/ohz+oHT+AXMMCUljthQxG6TyZ6ysKnQX
   53FLsRqnoEi+lV/njBa7wEvuVmdE277J+ysB0rOblxRzLB+9I5I/iwoz7
   vgJ/CdGDyJRP3VJtP1Va987rkpnlk2fU7CLa3tqg3MZmbJqfIFs8IC6Na
   DqN6e6xKwFd/Rn5n1j0AqF5ZaIPGJ62FbrMRlg8/680J/ZwwkCrKIC4+y
   76CWGqeC2vCcvk5eOXOacex00ww7kC1LAv9rPoq4fBQNtXCo3UvGX2JQY
   P2kVwtKE9UaGWNAfk0eozBJOP8z818jCCDRXI+tkRQX8asapvuMU6c5iv
   Q==;
X-CSE-ConnectionGUID: 7vm9hkwkSDe7/PAQ35fYQw==
X-CSE-MsgGUID: Q+rYN3x5Q6a+6uS0C1psBQ==
X-IronPort-AV: E=Sophos;i="6.29,100,1794898800"; 
   d="scan'208";a="299296896"
X-Amp-Result: SKIPPED(no attachment in message)
Received: from unknown (HELO email.microchip.com) ([170.129.1.10])
  by esa5.microchip.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES128-GCM-SHA256; 14 Dec 2026 07:30:54 -0700
Received: from chn-vm-ex02.mchp-main.com (10.10.85.144) by
 chn-vm-ex04.mchp-main.com (10.10.85.152) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.1.2507.58; Mon, 14 Dec 2026 07:30:53 -0700
Received: from DEN-DL-M70577.microsemi.net (10.10.85.11) by
 chn-vm-ex02.mchp-main.com (10.10.85.144) with Microsoft SMTP Server id
 15.1.2507.58 via Frontend Transport; Mon, 14 Dec 2026 07:30:51 -0700
Date: Mon, 14 Dec 2026 15:30:50 +0100
From: Daniel Machon <daniel.machon@microchip.com>
To: Alex Guo <alexguo1023@gmail.com>
CC: "Chester A. Unal" <chester.a.unal@arinc9.com>, Daniel Golle
	<daniel@makrotopia.org>, Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean
	<olteanv@gmail.com>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet
	<edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	<netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>, <linux-mediatek@lists.infradead.org>
Subject: Re: [PATCH net] net: dsa: mt7530: skip multicast entries in
 mt7530_port_fdb_dump()
Message-ID: <20261214143050.fwl6wsrf3ervxxdk@DEN-DL-M70577.microsemi.net>
References: <179665763555.1182088.8020433850367911296@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <179665763555.1182088.8020433850367911296@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_063056_491257_F326F6BC 
X-CRM114-Status: GOOD (  10.74  )
X-Spam-Score: -6.0 (------)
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> mt7530_port_fdb_dump() walks the whole ARL table and reports every
> entry whose port map contains the port. Since MDB support was added,
> mt7530_port_mdb_add() installs multicast groups as static entries in
> the same ARL table, so these groups are also reported through the
> unicast FDB dump.
> 
> This happens whenever a multicast group is offloaded to a port, e.g.
> with "bridge mdb add dev br0 port swp0 grp 239.1.1.1" or by IGMP/MLD
> snooping: the group address then shows up in "bridge fdb show" as a
> static FDB entry of that port.
> 
> Skip multicast addresses in the dump, as done for b53 in commit
> d42bce414d1c ("net: dsa: b53: skip multicast entries for fdb_dump()").
> 
> Fixes: 5a30833b9a16 ("net: dsa: mt7530: support MDB and bridge flag operations")
> Signed-off-by: Alex Guo <alexguo1023@gmail.com>

LGTM.

Reviewed-by: Daniel Machon <daniel.machon@microchip.com>

