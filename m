Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5591D606A31F
	for <linux-mediatek@archiver.kernel.org>; Fri,  1 Jan 2027 14:57:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A1TscBWv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=blue-wave.net header.i=@blue-wave.net header.a=rsa-sha256 header.s=default header.b=jrYoGc2d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kTtQgB4h5RZ3De7+mNsh2I4U/pnmRjnmWv080KJ+Zy4=; b=A1TscBWvGnoA2A
	r8+uyQS4w3XEKOddkkBGrPQN3nxmQM59pf9hYizDhGVTyOsNe2X3G6glsC88i3Xr0iuqQR7gG/uOi
	fg+tcy4AXeRK96vALHKZWWCnJNr/VqlHzO+DQtxAMdmnDSOW9KnZ3V6d9WJldj0/d6z9urgf/UWU5
	Jc/uYSktpC5UutLA9hy2ran7URuhgLJ3WdH+0//m/EmpOb+5N38xL6K/2KB6j2gASLnrTlsjV8QNR
	rSuMGjRqpFKJI1defhArUCon1UMY1hlvlEzaTWdddKjIXJcFVRR1GtIHnxUg0dGjiyZV7go8LuILw
	jt2sC8/8zOqlZ6QUcI6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xje4D-00000001a0v-3LfC;
	Fri, 01 Jan 2027 14:57:17 +0000
Received: from mailgate6.quickhost.uk ([194.146.44.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xje4A-00000001a0b-34kM
	for linux-mediatek@lists.infradead.org;
	Fri, 01 Jan 2027 14:57:16 +0000
Received: from mailgate6.quickhost.uk (localhost.localdomain [127.0.0.1])
	by mailgate6.quickhost.uk (QuickMail) with ESMTP id 2CB542385F
	for <linux-mediatek@lists.infradead.org>; Fri,  1 Jan 2027 14:57:09 +0000 (GMT)
Received: from cpanel98.myserverhost.uk (cpanel98.myserverhost.uk [80.64.217.98])
	by mailgate6.quickhost.uk (QuickMail) with ESMTPS
	for <linux-mediatek@lists.infradead.org>; Fri,  1 Jan 2027 14:57:05 +0000 (GMT)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=blue-wave.net; s=default; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=kTtQgB4h5RZ3De7+mNsh2I4U/pnmRjnmWv080KJ+Zy4=; b=jrYoGc2dnOO3
	OG4caIaA/xNwmyqA/kVORpH85hgXI+aVa7Qlz5xO82jlSzBUFnJbmtGQdMypi5hEqaMYwxa+BQIRx
	96FLM6NlJ+ezhluyJL1A6mCsyGyNMXgeLz7hnycTBWkgNHNk0xNdPFLrZMXc1axMLCr7KnHUQMgQY
	jVzeebZ0vWpOrqw/H28powcW8EOujwi6sm00xSoUFSHNhCO6HXCFoDSsL5SpqyMqMaZn4liizuhZz
	gALA1cwfRyUPsFCGEbWw7vXJwV1KpHBDDCYGFwNDq0Nk2cBE7J8A5CobIZMKklY7a+8zUPQrk5Dug
	us8xcr9JHEGieFqE21DfEQ==;
Received: from [150.228.39.83] (port=7651 helo=lx-15.lan)
	by cpanel98.myserverhost.uk with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <rob@blue-wave.net>)
	id 1xje42-000000078Pv-1hvI;
	Fri, 01 Jan 2027 14:57:04 +0000
From: Rob White <rob@blue-wave.net>
To: lucid_duck@justthetip.ca
Cc: nbd@nbd.name,
	lorenzo@kernel.org,
	ryder.lee@mediatek.com,
	shayne.chen@mediatek.com,
	sean.wang@mediatek.com,
	albecken@mtu.edu,
	martin@rfdeck.de,
	linux-wireless@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: Re: [PATCH mt76] wifi: mt76: connac: set a retry limit so injected rates are used
Date: Fri,  1 Jan 2027 14:56:04 +0000
Message-ID: <20270101145604.152107-1-rob@blue-wave.net>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231204638.29502-1-lucid_duck@justthetip.ca>
References: <20261231204638.29502-1-lucid_duck@justthetip.ca>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - cpanel98.myserverhost.uk
X-AntiAbuse: Original Domain - lists.infradead.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - blue-wave.net
X-Get-Message-Sender-Via: cpanel98.myserverhost.uk: authenticated_id: rob@blue-wave.net
X-Authenticated-Sender: cpanel98.myserverhost.uk: rob@blue-wave.net
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_065715_187744_D02565AB 
X-CRM114-Status: UNSURE (   0.81  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Devin,

Thanks for this. I've tested it on mt7915 (MT7981, GL-MT3000) running
OpenWrt snapshot with kernel 6.18 and mt76 8ff5a5a1 plus my connac fix,
injecting from one 802.11s mesh node and capturing on another.

With your patch, injected legacy frames went out at the requested rate
at every rate from 1 to 54 Mbit/s. Before it, the legacy rates I tried
(6, 12, 24 and 54 Mbit/s) all went out at 1 Mbit/s. HT MCS 7, HT MCS 15
at 40 MHz and VHT MCS 8 were still honoured. Injected unicast data
frames also went out at the requested rate, legacy, HT and VHT.

Normal mesh multicast still goes at the basic rate, and the mesh stayed
up with no change in airtime accounting.

Tested-by: Rob White <rob@blue-wave.net> # mt7915

Rob


