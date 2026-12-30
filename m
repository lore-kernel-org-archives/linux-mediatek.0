Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9FE0606A335
	for <linux-mediatek@archiver.kernel.org>; Wed, 30 Dec 2026 02:26:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jSWQNmHU;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TffU1EBA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gpJxPwRv6uTZhI2aC1A6mFBg203p2AHIhKBx7FdVrSY=; b=jSWQNmHU7l3W1F
	EK7aHg2rzNrEA9y9wnj4QVLBq4cFsugKLhMLgTuVPHB5UC8pZV55+nXyzqEJtKK8/4v3u5DL803vL
	iYgxIaduD32YAfvv2iFaRXYcMz/Hwb7oaCunfra+kx6VM4X4sndE7QRdS/jnv5zc11CIkh5YIUlFt
	IzVi9Ah41MlQ2cF3jhw1dcA8B4YeLlzMG+X3ZhicZWyhCKPB2KluYwHaBtxUVm5xbM1LJpF0u1vJt
	+vDi8qbJ7FP4f354I/eRKZD5ghpxZs2J2e8x3S88t66CIpsF6D/kHyBkC0RpIoiDxc1kN1xdpF4ek
	9dUvD0QZQxicUvp8NGqA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xijOq-00000004wWQ-1sZj;
	Wed, 30 Dec 2026 02:26:48 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xijOo-00000004wW6-3w3P;
	Wed, 30 Dec 2026 02:26:46 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9D0F542BCF;
	Wed, 30 Dec 2026 02:26:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 115461F000D9;
	Wed, 30 Dec 2026 02:26:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798597606;
	bh=gpJxPwRv6uTZhI2aC1A6mFBg203p2AHIhKBx7FdVrSY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=TffU1EBA7Tw5ZIlvK9Hdos0PtXhSe7kTrSHKzoF9J2lImX8FkxkPvjifVxtJj+1z5
	 FZfHBcPjId9SQv07hdCii1j+g1ERXQG4e3SgDNBEy+f+bJjBNSN6Un0gdyGMaZ+C2Y
	 zVu+NDNcSfujP/TaotudQxLSmgdBQe0vRLwGH4pT0GohgWyzeNZdwdHGIld+PpGE8T
	 CbldLdSyDLLWFTNmK+BVL+QsPk44wOu8LaH2E4UQdkEYPyZzmLPC8YCBohMdMZWwdh
	 yTJKHaecU5x8cdX216OLwgZa/T0Z5GSqNVDc8OPWGUt0A0IuDxHGl703TtTJ++5mYF
	 xzX0Ls8aD341A==
Date: Tue, 29 Dec 2026 18:26:45 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Cc: dormancygrace@gmail.com, Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi
 <lorenzo@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Pablo
 Neira Ayuso <pablo@netfilter.org>, Elad Yifee <eladwf@gmail.com>,
 netdev@vger.kernel.org, linux-mediatek@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net 0/3] net: ethernet: mtk_eth_soc: balance PPE
 resource lifetimes
Message-ID: <20261229182645.24388df5@kernel.org>
In-Reply-To: <20261223-mtk-ppe-fixes-v1-0-a77496249fd8@gmail.com>
References: <20261223-mtk-ppe-fixes-v1-0-a77496249fd8@gmail.com>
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
Sender: "Linux-mediatek" <linux-mediatek-bounces@lists.infradead.org>
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 23 Dec 2026 08:51:49 +0000 Gleb Pesin via B4 Relay wrote:
> This series is based on the eight Ethernet resource fixes in [1].
> In particular, its removal path requires the coordinated MAC teardown.
> Apply [1] first, then these three patches.

We don't support dependent series. Life is insane enough as is with all
the LLM spew :/ You'll need to send this when it can be applied.
-- 
pw-bot: cr

