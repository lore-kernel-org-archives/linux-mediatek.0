Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 478AB606A338
	for <linux-mediatek@archiver.kernel.org>; Wed, 23 Dec 2026 16:49:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pEi3naeV;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nBik9wP4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RDlOs7yIMkV352CIzhtfMNHO2Xjxw5qyb2PkZFEmNXQ=; b=pEi3naeVU+uPeb
	o4iEaJ6+y/do3stFCspXYEUtVP8gXJSE10bRtAUkwZJrTxfsi84MQMI0LFUBbLA5DV6BQSM9a/cyl
	FhPFAvz9s8UZxVPkDN2KXoJsQx4K9huHOssZSz7wttJT9LdysrhTtn2SsWwSc3CPJqOO+aVpntALn
	kPkUZWQsYp70z7t7bBuk+CoSudmnIRe4QfJdJ0gK1Gl9x24CXqV0CVeSCOl5SDqdcKeZYI7CE4eJf
	iXEIEYO52KW5rPSKmDFf+AxurTJvcZ0pOSzEIhH7iQJfwlWXTBfg4ljHijJTYMfxX+OzeARpdWKwU
	tYAxrIHBhwMUahMD/llw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPX8-0000000DrBE-1S4D;
	Wed, 23 Dec 2026 16:49:46 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPX4-0000000DrAI-0nlL;
	Wed, 23 Dec 2026 16:49:42 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id ACECF43F87;
	Wed, 23 Dec 2026 16:49:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D7171F000D9;
	Wed, 23 Dec 2026 16:49:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798044580;
	bh=RDlOs7yIMkV352CIzhtfMNHO2Xjxw5qyb2PkZFEmNXQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=nBik9wP4oZzoauKdOUuAk8METpkrDdjudbLK/Ik5kEsd6Df8mD3So3R8zdFmGN2SX
	 z09SKzZ9PSo/mfC/Ju3zMPG/RvXMQZTUM11j4kkf9g6C7EypQOHRDDfGgf5cLUaCED
	 FPkAA4wfKF9asOktIzRPjxb0jjKkuoOaBE7V1laGw26Q7TVz9TEBZBbYMqrVryIAKL
	 ZuwmUPVSOpSqlfpluleC0Gfce/xSiPU+hZ62tx2XYbYksOarhlT98XSUyut8llQvZD
	 /UXx/lkHNt5M17UmIc7Xl/eyocP6yANozaXzerbJJuTbhQs7Q8JXCKAT8wnKNqoS/v
	 vAyIsWZusKh9w==
Date: Wed, 23 Dec 2026 08:49:39 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Veltos-Core via B4 Relay <devnull+veltoscore.proton.me@kernel.org>
Cc: veltoscore@proton.me, Felix Fietkau <nbd@nbd.name>, Johannes Berg
 <johannes@sipsolutions.net>, Kalle Valo <kvalo@kernel.org>, Matthias
 Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
 <angelogioacchino.delregno@collabora.com>, linux-wireless@vger.kernel.org,
 linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH wireless-next v3 2/2] wifi: mt7601u: add Access Point
 (AP) mode support
Message-ID: <20261223084939.7beeee79@kernel.org>
In-Reply-To: <20261224-mt7601u-ap-mode-v3-2-85e71a813470@proton.me>
References: <20261224-mt7601u-ap-mode-v3-0-85e71a813470@proton.me>
	<20261224-mt7601u-ap-mode-v3-2-85e71a813470@proton.me>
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 24 Dec 2026 00:02:57 +0800 Veltos-Core via B4 Relay wrote:
> - Expose BIT(NL80211_IFTYPE_AP) in wiphy->interface_modes. Intentionally
>   omit IEEE80211_HW_HOST_BROADCAST_PS_BUFFERING because USB has no
>   hardware TBTT/beacondone interrupt to release buffered bc/mc frames
>   deterministically after a DTIM beacon.

This is why AP support is intentionally left out.

These USB chips are not suitable for AP use. Please point your LLM at
something else.

Nacked-by: Jakub Kicinski <kuba@kernel.org>

