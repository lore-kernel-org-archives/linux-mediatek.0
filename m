Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6D9A606A333
	for <linux-mediatek@archiver.kernel.org>; Sat, 19 Dec 2026 01:10:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PnqsZ7r5;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L6DkVCJb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=b3AeE/Ncqw3+2IzoRR1tQHCgv9AQW0bMp1idvZyS7zg=; b=PnqsZ7r5ykyVsp
	AzGbaLHY6mwdyWwkq83xHHdvLDMXnxwRnH5+X+tJRhRJBlPZBng8E27Zm9CNpS6iXDdZ2hAGnDQcp
	sDhf/hAlcEvdqRvkLjzfgYhbnc6vOlWiUKzcY8GmJ6lcvupEQT83R5e0opnGmzaUCVHAPeP/Wvd5P
	cbI9ACLv9ejgn4nZ3aLNtDNzD5Qa3fJ8GuUQoxz1HTpzaHGQu2fKhLUtBl21n2ySg1XkNji09Hmc3
	+RY1mDTkirziJSLhIq0gaFoAG+fdfW/0lCTdePPmDTYqBT7blZTf1pEClJCCl+UEjdyHVbn5V8FyC
	BUzeivykLjoPlz3FMMpA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeixd-00000003rau-0Rnq;
	Sat, 19 Dec 2026 01:10:09 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeixa-00000003rab-1ugt;
	Sat, 19 Dec 2026 01:10:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D646342E4D;
	Sat, 19 Dec 2026 01:10:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B52351F000DD;
	Sat, 19 Dec 2026 01:10:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797642605;
	bh=b3AeE/Ncqw3+2IzoRR1tQHCgv9AQW0bMp1idvZyS7zg=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=L6DkVCJbwWAoGjTjUUiPVfM5wti/nCyGrYnHbChwXUDzrVGr1MfwSw3efZaBtUIGR
	 mbLQYxWNjM2MxB3cDp+h12n8xzDDJrEOHEDCa+lHRCLKCQqbuQGNVWVLZVrs6y9qNU
	 IGQohAbfHM+AKYWxqxPWoZkblsXdFd9T49kne5e8eKo3Vqx221814GjpC/CxJK9YPH
	 a7L0xM2qH9e+Mqlt84uhVgR9aC+rYyoS7BOf2Z4pywOZ61kfqreJDNhNQWZVCZONJ2
	 tYw8qEDAHBRMSG6lcV+37I/5SdHltqBTL4p9pGgPpkjH6kc36WYxi/8i3+109VjhO0
	 R6POYlrGLKmRg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACC9A39301AA;
	Sat, 19 Dec 2026 01:10:05 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH v3] net: wwan: core: don't expose ports before their
 driver
 is ready
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179764260450.2068621.3675309070125198940.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 01:10:04 +0000
References: <20261210-wwan-port-ready-v3-1-4ae398d98bc1@oss.qualcomm.com>
In-Reply-To: <20261210-wwan-port-ready-v3-1-4ae398d98bc1@oss.qualcomm.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: ryazanov.s.a@gmail.com, johannes@sipsolutions.net, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 stephan@gerhold.net, chandrashekar.devegowda@intel.com,
 haijun.liu@mediatek.com, ricardo.martinez@linux.intel.com,
 gregkh@linuxfoundation.org, netdev@vger.kernel.org,
 linux-remoteproc@vger.kernel.org, linux-usb@vger.kernel.org,
 stable@vger.kernel.org, sashiko-bot@kernel.org, matthias.bgg@gmail.com,
 angelogioacchino.delregno@collabora.com, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to netdev/net-next.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Thu, 10 Dec 2026 16:59:19 +0100 you wrote:
> Since it was added, wwan_create_port() registers the port device, so the
> port can be opened and started before the function returns. Port drivers
> only store the returned port pointer after that, and their RX and TX
> completion paths read it from that field. A port opened in this window
> can complete a transfer while the field is still NULL, e.g. in
> mhi_wwan_ctrl:
> 
> [...]

Here is the summary with links:
  - [v3] net: wwan: core: don't expose ports before their driver is ready
    https://git.kernel.org/netdev/net-next/c/30c32ed49bb6

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



