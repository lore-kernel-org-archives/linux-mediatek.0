Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BB20606A68A
	for <linux-mediatek@archiver.kernel.org>; Wed, 30 Dec 2026 19:30:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kXyPDIHn;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fDETMMoz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Cy40WwBHS+OiuX5qIDx7ZGbc45V02X26V5EVwGKML+8=; b=kXyPDIHn7ujKUb
	om8yF8sAWuU3gpbOumBjeZ8YmGrsMAujDq7joRHmG/GbM2O/bQPJuxUdN0Sqvnlo3PmJOA/AiT/Xe
	vdsGmX/BVhO/EqBK+tSGAWmSmzPipvXc9SVEL4ucD6/fTQCW07L1vwMeUkFeKkKTipFYDzVUSHHPs
	KWixkQFCBz1l8I/0/PzrdKI4CxRis3QCt8fsCrABHEyHxSCt7Ny0FhdFMU3ge+kktFDN8PGqPhIq5
	pUg9DI4AuylGWtB74NH7jHxO5xJaeSDewttjEmRXzewYlzmmoIq2HQ44OUcVi9cigwlmSmC5GVQf/
	TPjjb7PMSMUi6UxRLH4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xizNE-00000006IKO-1HRh;
	Wed, 30 Dec 2026 19:30:12 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xizNC-00000006IJl-4AYF;
	Wed, 30 Dec 2026 19:30:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6198744774;
	Wed, 30 Dec 2026 19:30:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46EE71F000DB;
	Wed, 30 Dec 2026 19:30:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659010;
	bh=Cy40WwBHS+OiuX5qIDx7ZGbc45V02X26V5EVwGKML+8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=fDETMMozHOjo0ajuRKqPvew9yO5NV6GpxA26wxklCjbBWUX3mXtGd7aMtc9/T41Ub
	 92ol94hoVA0HPmQOYONNXWygR27qflGfzqHVvCQAimDFnKGPtXiILOUQTzIRgtIdUC
	 2E4WFcZ5UH2Pq33SW1556XhYGlljEY755gJMABy+vZgTS1ZPWMSB297G6i4U0Jyp39
	 dYrGuFDY8oG65jpyoMpU2HNobpmwRgFRjb4DFaisrZlQSmu+YAorkTjBxSo3YV0eul
	 AhTIoSHVYVtQdQ9fSXeR7aJ2QyWBm2G+qgEc8cg9D8gp09Gj0aJmhHnJ+Bux+oLlEW
	 tp8VVAZn2N16g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3CFFA380820F;
	Wed, 30 Dec 2026 19:30:10 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net] net: dsa: mt7530: keep the filter ID when removing a
 VLAN member
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179865900878.3646847.9951925490425971023.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 19:30:08 +0000
References: <20261225-mt7620-fid-net-1225-v1-1-47799c0c0c3f@gmail.com>
In-Reply-To: <20261225-mt7620-fid-net-1225-v1-1-47799c0c0c3f@gmail.com>
To: Gleb Pesin <dormancygrace@gmail.com>
Cc: chester.a.unal@arinc9.com, daniel@makrotopia.org, andrew@lunn.ch,
 olteanv@gmail.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, matthias.bgg@gmail.com,
 angelogioacchino.delregno@collabora.com, dqfext@gmail.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Fri, 25 Dec 2026 17:38:55 +0000 you wrote:
> From: Gleb Pesin <dormancygrace@gmail.com>
> 
> All VLAN table entries use FID_BRIDGED, the filter ID for which
> mt7530_stp_state_set() programs the port state. When a port is removed
> from a VLAN that still has other members, mt7530_hw_vlan_del() rebuilds
> the entry without the filter ID, so it falls back to FID_STANDALONE.
> The STP state of the remaining ports no longer applies to that VLAN,
> and a blocking port starts to forward its traffic.
> 
> [...]

Here is the summary with links:
  - [net] net: dsa: mt7530: keep the filter ID when removing a VLAN member
    https://git.kernel.org/netdev/net/c/891e3c66fca9

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



