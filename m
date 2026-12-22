Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98058606A31A
	for <linux-mediatek@archiver.kernel.org>; Tue, 22 Dec 2026 22:40:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L0O41gC3;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZthlXzRm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Nk02FnzGaTFFf0EUwknUALynOv9wp2Nex0mNMovpsVw=; b=L0O41gC3LkHLZK
	Li0AstcGpse1KhIpMWM60KqsRABHo2pt/vng70/CiJIjSKOBp+YN/RiXqcqLZsgrCiObcyPI/Qzp+
	R8NTi7vRXom+OKar0d7yCYWUuxQwFne1+PJGqjZhk0rPCOpNNNEiudL8Na8zO991xw1eU89+YHCH4
	pOnKNWZSk4xtD/uwlazcWP0iFt/DbkoWHYIdqw0XBR6aCvbHf0e6kIy3z7IMqQrDuyt4qTH8BJEUq
	iOu63aOY4rADVb08hD6475NXpgNpTR4/kjddE4wsrUJfDq5Ry1dBulVTgO3lgRJgv/m+9fkEalyPN
	ZVL+dXEo8gEdJKM/UrHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg8Wq-0000000Bk8O-4AmU;
	Tue, 22 Dec 2026 22:40:21 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg8Wf-0000000Bk71-3bYi;
	Tue, 22 Dec 2026 22:40:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1CC5E402F9;
	Tue, 22 Dec 2026 22:40:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F25EA1F000D9;
	Tue, 22 Dec 2026 22:40:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797979209;
	bh=Nk02FnzGaTFFf0EUwknUALynOv9wp2Nex0mNMovpsVw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ZthlXzRmcum7IBn548fCJLHRJEkB5EvTzjALxWpmIxfmb1mHlGgX4tlmkfPyteO/R
	 iCsJdkzOLkM+X8MUH95HJ1rA5vzvCi971aXh8bDRrxGSb8TZPz3+DNDAgApTPw9unb
	 8umkHH/X1EMe6tgGFjvzRTHcdi926VixjoXCzXAi5nh1SSaqfFo3j1u3V5P6bexdJk
	 OkkVFKXyqfvrSjyseK9UNZMCw4Mz/Zr+nAuEA+oVFOslMkQkTk0FyH/odiSqv9vBH+
	 rHz97z1CONbzegBYw/X7byM1PuVx01PM/eDBDOiD4jk920o6OFuiodJWTDCnDRLBDX
	 jToK44v9wB6Ew==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9D5F3808236;
	Tue, 22 Dec 2026 22:40:08 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net] net: dsa: mt7530: refresh port isolation when joining
 a bridge
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179797920750.1323545.8970761003699350866.git-patchwork-notify@kernel.org>
Date: Tue, 22 Dec 2026 22:40:07 +0000
References: <20261215-mt7530-isolation-v1-1-d7a116ad41fc@gmail.com>
In-Reply-To: <20261215-mt7530-isolation-v1-1-d7a116ad41fc@gmail.com>
To: Gleb Pesin <dormancygrace@gmail.com>
Cc: chester.a.unal@arinc9.com, daniel@makrotopia.org, andrew@lunn.ch,
 olteanv@gmail.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, matthias.bgg@gmail.com,
 angelogioacchino.delregno@collabora.com, arinc.unal@arinc9.com,
 wojciech.drewek@intel.com, mschiffer@universe-factory.net,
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

On Tue, 15 Dec 2026 13:20:57 +0000 you wrote:
> From: Gleb Pesin <dormancygrace@gmail.com>
> 
> After two isolated ports leave a bridge, their cached isolation
> flags survive. Enslaving them again with default bridge port flags
> still leaves each peer out of the other's forwarding matrix. DSA
> does not include BR_ISOLATED in the flags it inherits or clears.
> 
> [...]

Here is the summary with links:
  - [net] net: dsa: mt7530: refresh port isolation when joining a bridge
    https://git.kernel.org/netdev/net/c/533fe0736cb2

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



