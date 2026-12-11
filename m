Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BB89606A31D
	for <linux-mediatek@archiver.kernel.org>; Fri, 11 Dec 2026 14:44:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I8X18aTx;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aWvL2pXQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PlVCKYvep5oPbUvEYLRpmm8WDWoFCzPOSMjsb/Uxt48=; b=I8X18aTxNDi/KC
	kgeoO2N1wS0lYnJ5DRy8pqiiRhORc2ZIpZsuW1QdpRIY3cP4d/6zO40ITkck608ykb8wNyAbii3VI
	VFyyYxBuPktDfCFsUNamirHWWx1/eplVDVEnNFOwFTyPCaAZbk7nja205PsREUpmihDT4uBFm/BG4
	2DZl6L9/NONGT/9bW88s5ukMmCK7tfJ70l1TTz54iOmY8hyIcxZH1MwW/WfzzqM2k8Zu2wLdfSeue
	fbyjS7T9j7+RVKRo4JDUtl6Fn18VJPtshJZYHtYlXAku9njyTs66JFiFOJVCKgRveNrssvslxAJwv
	a+h4mTRVHSQA2Db0Wg0w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1r4-000000010hv-444b;
	Fri, 11 Dec 2026 14:44:14 +0000
Received: from out-52.mta0.migadu.com ([2001:41d0:1004:224b::34] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1r2-000000010fn-1P7g
	for linux-mediatek@lists.infradead.org;
	Fri, 11 Dec 2026 14:44:14 +0000
X-Envelope-To: linux-mediatek@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=PlVCKYvep5oPbUvEYLRpmm8WDWoFCzPOSMjsb/Uxt48=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797000247; v=1; x=1797605047;
 b=aWvL2pXQFt+5wk4sD0lCEYjc0EOv1LYNVpoipFBGOnLK9uhY7iDEP1A78mEQpryuw/Qefe6+
 5rRPzplhUZWj4/7NmQ136r85j7SJFTHb2ir0R6kjZrqT3q0x+pubArncWX2/91XyNf+cqklFd9v
 xzEsoUvIo7AR+nn4PzEUktN0=
X-Envelope-To: linux-mediatek@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id aca2ade766ed9788;
	Fri, 11 Dec 2026 14:44:07 +0000
X-Mizu-Trace-ID: aca2ade766ed9788
X-Migadu-Flow: FLOW_OUT
Message-ID: <ddd2cd92-4952-4ae6-a095-3599e734ab6a@linux.dev>
Date: Fri, 11 Dec 2026 15:41:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 00/12] soundwire: mediatek: add MediaTek SoundWire master
 driver
To: Trevor Wu <trevor.wu@mediatek.com>, Vinod Koul <vkoul@kernel.org>,
 Bard Liao <yung-chuan.liao@linux.intel.com>,
 Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-kernel@vger.kernel.org, linux-sound@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 Weiyi Hsieh <weiyi.hsieh@mediatek.com>, David Cemin <dcemin@nvidia.com>
References: <20261211092750.47819-1-trevor.wu@mediatek.com>
Content-Language: en-US
From: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
In-Reply-To: <20261211092750.47819-1-trevor.wu@mediatek.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_064412_663604_43D0DA8F 
X-CRM114-Status: GOOD (  21.64  )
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Well, it's not every day that we have such a big/new patchset to review.

Thanks for sharing this.

> The manager is based on the Cadence SoundWire IP, and its master control
> port registers largely follow the Cadence layout. This driver still does
> not use cadence_master.c, because the control flow verified on this SoC
> differs from what that code provides to its existing users. The flow in
> cadence_master.c might work on this SoC as well, but checking every aspect
> of it here would take significant effort. Supporting the verified flow in
> cadence_master.c would need many new options in shared code that I cannot
> test with its other users. Keeping the IP control in a separate file avoids
> disrupting them, and also makes it easier to follow any future
> customization of the IP by MediaTek.
I must admit I find a number of directions controversial, specifically
this suggestion to fork and re-implement the Cadence IP support.

It's possible that it's the right decision in the end, but you'll have
to explain why with technical details. It wouldn't hurt e.g. to describe
what parts of the IP are used differently. IIRC the Cadence IP has been
around since 2015 and it's rather small. I find it surprising that you'd
find ways to use it in completely incompatible ways requiring
duplication of everything.

One difference that I see in patch 2 is the use of polling for commands
v. an interrupt. That's a valid use of the IP, but I don't see this as a
good-enough reason to introduce a different module that uses the same
register layout, the same MIPI DisCo properties, the same concept of
ports and PDIs.

At the same time, the calculation of block offsets and bandwidth
allocation isn't dependent on the Cadence IP, that should be indeed part
of a Mediatek-only module - just like Intel did.

An additional comment beyond the code partitioning/reuse open is "how is
this IP connected to the rest of the system"?

- Patch 11 introduces a stand-alone _HID ACPI device, that's something
we haven't seen so far. I see this as raising interesting suspend-resume
problems if there's no parent-child relationship with the rest of the
audio subsystem. I didn't see any mention of suspend-resume btw, which
is probably 90% of the job for a controller driver...

- In addition, it wouldn't hurt to describe how data will flow from the
audio subsystem to the PDIs and data ports. The Cadence IP was
deliberately designed to allow for all sorts of connections, be they
DMAs, FIFOs, you name it. I see a description of data ports as PGAs, a
demux to reach PDIs, but nothing about the host-facing connections.
Somehow there's got to be a DAPM graph continuity with some elements of
this IP tied to FEs, BEs and DAIs, no?

And before you say "this is all addressed in the other patchset", I did
look at those additional 15 patches and found *another* ACPI NVDA9022
_HID, and yet another platform device for the machine driver. So 3
platform devices and still no power management?

Can I please ask that you show with ascii-art or simple text how the
various parts are connected? Also a tentative plan on if/when power
management would be introduced would help review. Thanks!


