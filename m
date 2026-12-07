Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A369606A33B
	for <linux-mediatek@archiver.kernel.org>; Mon,  7 Dec 2026 21:40:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yhzPbhym;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VtGKzYn/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=1DeZ5K1yCrVkf5YYxCTz8ZDl3KdQx2el+7z+kR1DFzo=; b=yhzPbhymJpz4rQ
	8pPqZW0AfwsLxDjae/+BEwJZs2mbPEbphwYAVBZD7Q0FSPgPGLJlD43Ox9wnKgeoxDJrDr2z/3jPG
	f42PDskwkBHIimVaiILGtvjhln6E8IEtbxEXY/Vewnl2MxlYBFLda1TbYwGb/ou3M3edaGdpLU142
	bK+WPFd7gwnZZtSgqqJHukxynHlniuzRpNO0nsv78vGFv1onlljfT3merij+4yD+bHjhovjJg2JMg
	jZ2yddVmtAQSwYN+Cx5WlflvcTSXpWgdAYbwXYHzqcEUFzGYIb2s55mbMlxGacz4+Njx1kuHuCCQb
	Nvq7PJJ+XvSpLSS2tVxg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagRK-00000007UrH-2DFW;
	Mon, 07 Dec 2026 21:40:06 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xagRJ-00000007Ur1-4BGl
	for linux-mediatek@lists.infradead.org;
	Mon, 07 Dec 2026 21:40:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 86FF0449C3;
	Mon,  7 Dec 2026 21:40:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B4481F0093B;
	Mon,  7 Dec 2026 21:40:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796679605;
	bh=1DeZ5K1yCrVkf5YYxCTz8ZDl3KdQx2el+7z+kR1DFzo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=VtGKzYn/fdZ9rc6BtOknC2yzn98sZ8tVNOva/D8LJAVqhAOSCUV85ytiWxUfFq0Ji
	 Eh63OnIOUEP7ztExbKMjHuKwluBCsr6VTGKpKOMhAQ7FXJfjIwaIZQWMLjOgGSkqgF
	 tIuu1EOTGGqtwNFUd1olCFWKBJU2TUP7mclbdJL22uQvaAZIiEhDsQPbGUdRiov5cV
	 6p/Sv4W9MraEhQ5GT7ThOhRgUJoEPLqAHlCfiQZK/Tn9IKfXDUPHlzdzr954OAL9u0
	 WawdXPeaZR+WXHX927hAs/GrLvqaslNcnu60ekibtY9oO5I/o1zNwrxgX31qL+xE1Z
	 kdq63QqO8X1oQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59C13380044D;
	Mon,  7 Dec 2026 21:40:05 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH RESEND] Bluetooth: btusb: Do not set
 BROKEN_ENHANCED_SETUP_SYNC_CONN for newer MediaTek chips
From: patchwork-bot+bluetooth@kernel.org
Message-Id: <179667960415.279437.14996083203531912724.git-patchwork-notify@kernel.org>
Date: Mon, 07 Dec 2026 21:40:04 +0000
References: <20261207020345.22917-2-chris.lu@mediatek.com>
In-Reply-To: <20261207020345.22917-2-chris.lu@mediatek.com>
To: Chris Lu <chris.lu@mediatek.com>
Cc: marcel@holtmann.org, johan.hedberg@gmail.com, luiz.dentz@gmail.com,
 hao.qin@mediatek.com, sean.wang@mediatek.com, will-cy.Lee@mediatek.com,
 ss.wu@mediatek.com, linux-bluetooth@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This patch was applied to bluetooth/bluetooth-next.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Mon, 7 Dec 2026 10:03:44 +0800 you wrote:
> HCI_QUIRK_BROKEN_ENHANCED_SETUP_SYNC_CONN was set for every MediaTek
> controller, which makes the host fall back to HCI_OP_SETUP_SYNC_CONN
> for SCO connections. MT7921/MT7920 and the older MT7663/MT7668 need
> this fallback, but the chips released after MT7921 are expected to
> handle HCI_OP_ENHANCED_SETUP_SYNC_CONN properly. Note that the chip
> model number does not follow the release order.
> 
> [...]

Here is the summary with links:
  - [RESEND] Bluetooth: btusb: Do not set BROKEN_ENHANCED_SETUP_SYNC_CONN for newer MediaTek chips
    https://git.kernel.org/bluetooth/bluetooth-next/c/37d36a7c7d90

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



