Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E4F8606A686
	for <linux-mediatek@archiver.kernel.org>; Wed, 30 Dec 2026 02:22:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=drVLYhXS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uk5RS74W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:In-Reply-To:
	Message-ID:Subject:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0UZK34B77v9/4Fyl5W8Vz8TPi7+r1tj4owIqrlUIekI=; b=drVLYhXS2okjWzbtyTSMSfZ28I
	og6Th7XfBgZBHGhMsJpidCkRXA1j1P93UDFbt3BG1ZqfQ6z1Dj3U4dvDapDsSiWFnBX8bMfBcixjv
	ri707iNlYSGVuuPYUPg/ItCF5lspUAON4YRXGhU5Ps3Mehg20EWcTDqluaSjggGkjKLBIVpnyfR94
	/NBvw4ZVSA1UX0NJ/jp11F8bm0exls/YEHLR7H/OgU5oL2/MyYsXLAjbudgQpqZalPzQxtah02sLV
	YdNeMCWrw4phrfzjaHw1G5HQO5z5ui+vQ/p7y7lVZ+lwF0GbamNh1XNi7JKY8AU6mPvpc7oErwUC/
	pS4GWv7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xijKs-00000004w6X-3qlu;
	Wed, 30 Dec 2026 02:22:42 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xijKr-00000004w68-2Fps;
	Wed, 30 Dec 2026 02:22:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A8B3641231;
	Wed, 30 Dec 2026 02:22:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C500C1F000DA;
	Wed, 30 Dec 2026 02:22:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798597360;
	bh=0UZK34B77v9/4Fyl5W8Vz8TPi7+r1tj4owIqrlUIekI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Uk5RS74WHrGf807sF2Fa5B+ImiixaQG7VZeY3z02y4bGC4nF4AzKBDnzyBtCDjWQJ
	 GDLDDHzZHCb/UwxYJR4USVNw8LAm78Sysm0WnXZEvBvn24jeQOkI5wJ3slcAgc7DDX
	 RtVU7lNLHtkpi7MN/CvFIByficO2io0OJRod03TscQnHt3OGOo+9LDDuftEc7u/NfA
	 VGqiK2whMzMIGlX148E5P48nEGnueXMU7lnPCVefgGMF/g3HwAxZ/rvykTrRxtTfVW
	 2t3N1cXek5HydUbc//TiF0VcYzCkJkdBMsFbFcgpP5WIR7enwq8nYknCUIDKD390b8
	 kLUQEKoUp6wPA==
Date: Tue, 29 Dec 2026 18:22:39 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Subject: Re: [PATCH net v3 0/8] net: ethernet: mtk_eth_soc: balance
 resources and teardown
Message-ID: <20261229182239.5da6caca@kernel.org>
In-Reply-To: <20261223-mtk-eth-resource-fixes-v3-0-1d01af3e6104@gmail.com>
References: <20261223-mtk-eth-resource-fixes-v3-0-1d01af3e6104@gmail.com>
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
Cc: Alexei Starovoitov <ast@kernel.org>, Eric Dumazet <edumazet@kernel.org>, Stefan Roese <sr@denx.de>, Piotr Kubik <piotr@kubik.pl>, Daniel Borkmann <daniel@iogearbox.net>, John Fastabend <john.fastabend@gmail.com>, Russell King <linux@armlinux.org.uk>, Stanislav Fomichev <sdf@fomichev.me>, Paolo Abeni <pabeni@redhat.com>, Lorenzo Bianconi <lorenzo@kernel.org>, Jesper Dangaard Brouer <hawk@kernel.org>, Sean Wang <sean.wang@mediatek.com>, linux-mediatek@lists.infradead.org, John Crispin <john@phrozen.org>, Matthias Brugger <matthias.bgg@gmail.com>, dormancygrace@gmail.com, linux-arm-kernel@lists.infradead.org, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, =?UTF-8?B?QXLEsW7DpyDDnE5BTA==?= <arinc.unal@arinc9.com>, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>, bpf@vger.kernel.org, Michael Lee <igvtee@gmail.com>, "David S.
 Miller" <davem@davemloft.net>, Felix Fietkau <nbd@nbd.name>
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 23 Dec 2026 00:34:09 +0000 Gleb Pesin via B4 Relay wrote:
> Fix error recovery and removal with shared DMA rings. Allocate DSA
> metadata before DMA starts, account for each MAC's ownership, unwind
> clocks on failure and drain reset work. Close the MACs together and
> replace XDP programs per MAC without reopening devices.

Purely going by volume of Sashiko complaints I'm expecting a v4.
BTW if patches 3 and 4 are clean and have no dependency on 1 and 2
(I haven't checked) please consider sending them separately first
so we can merge them and don't have to keep respinning and growing 
the series.
-- 
pw-bot: cr

