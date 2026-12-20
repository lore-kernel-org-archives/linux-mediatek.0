Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49276606A31A
	for <linux-mediatek@archiver.kernel.org>; Sun, 20 Dec 2026 16:47:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=42F9EZR+;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SiB1rtS5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7+jZtaqC78Rl1cON7fGlpr/kX8kHfVHUI99js3zy+sA=; b=42F9EZR+C87pCE
	KFKwlodBAzf1l0m53MgTxbq25pdCXxIXf8ZS2gpgJRRcIAzVcprDXD3Y94Sgjb2kXLzRZGrJIaqSi
	vtkUbUK5JS2K28ZFBGReP2qHzkjp+Jc0Gt20AbOgCOZXChhADp6JTxiklF7ZnihXbyTUv5LHApFWC
	3QjOgJOViUo9Go+wfPRrGujX/MK70G2oH+/S5NHkMXOOcYMHIAaFO5AUi0skMUPxBEpDq7HSCVY1l
	zQ+a6GPWV2+cviQLrGCGXGFFmt9PYvL3L68mqF68SXKJ5WYdxxarGSZqwPdE3DIEpHzJoWTSNlBkM
	gwDBa8j18puFnvJGbdIA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfK4i-00000006ZZG-0Ai4;
	Sun, 20 Dec 2026 16:47:56 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfK4g-00000006ZZ1-1PG4;
	Sun, 20 Dec 2026 16:47:54 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B685F4452E;
	Sun, 20 Dec 2026 16:47:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 302771F000D9;
	Sun, 20 Dec 2026 16:47:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797785273;
	bh=7+jZtaqC78Rl1cON7fGlpr/kX8kHfVHUI99js3zy+sA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=SiB1rtS59QvIfCtjcTg+NeGCSyq9cLUoLxj1iyQg+gZsCP55tskG806x6JlKv5oLr
	 q4THA1pZvmL34i9lJwXAqA9NeZKReC/FwseZ0WKKlCNsBFuduvrVNTdzaMfAYBCX7m
	 xTN48hUPfsykuucSQvWNzciWIF5/Qpu/Z+8I85jvJhA8L2+j+DSlziP6XRJCZFxlR3
	 Z/uBDysTX0LkCjsrHLyVAY4Eeve9pZRvinn6QXIqRH8YTQJmyUVFDgM+z42QBoBdkq
	 eMIOV9cN9Xu825/IShnyDw6NeQIkoeGqCy1tLAlF++doPR22IsyFbmWimovfZ0olCN
	 AqpKcIQe8+4BQ==
Date: Sun, 20 Dec 2026 08:47:52 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Brien Oberstein via B4 Relay <devnull+coderbri.gmail.com@kernel.org>
Cc: coderbri@gmail.com, Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi
 <lorenzo@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Pablo
 Neira Ayuso <pablo@netfilter.org>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org
Subject: Re: [PATCH net-next 0/2] net: ethernet: mtk_eth_soc: flush the PPE
 cache as MediaTek's driver does
Message-ID: <20261220084752.1c52a2ab@kernel.org>
In-Reply-To: <20261220-mtk-ppe-cache-flush-v1-0-a5451d7e5269@gmail.com>
References: <20261220-mtk-ppe-cache-flush-v1-0-a5451d7e5269@gmail.com>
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 20 Dec 2026 11:03:04 -0500 Brien Oberstein via B4 Relay wrote:
> Two changes to when and how mtk_eth_soc flushes the PPE's entry cache,
> both bringing it in line with MediaTek's own SDK driver. With flows
> binding at a high rate, the current flushing makes the PPE relearn
> long-lived bound flows: it starts one over as a new unbound entry and
> sends its packets to the CPU until it binds again.

net-next is closed, please see announcements on the list
-- 
pw-bot: defer

