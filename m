Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AA5C606A322
	for <linux-mediatek@archiver.kernel.org>; Fri,  4 Dec 2026 23:59:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UrME7ogB;
	dkim=pass (2048-bit key, unprotected) header.d=justthetip.ca header.i=@justthetip.ca header.a=rsa-sha256 header.s=key1 header.b=NSd9mBtv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mFQWYEaRGcJVzmy5fOhwVhX5UudPx9ugMBysM1xdJs8=; b=UrME7ogB4X7SBe
	3a1Q7w+BT+HO6aONRBHVPdPX0EU6/Tnqull9RpS2TchZRXweDf/3yLPr/QwuqOThvEI/bkyLSYqMw
	0BymTt2T3Okm7Ays1s6yD8ynlIF+C7u5L92ImsNF6CKu8IWNlaQ+mHeuiDsvoezVFo5GXC9GZ/g7t
	Ak36PdCBtQ0+elYUlTQfRxipbQQ22Z0DYq9iWpyDrAm+mCA84+aDtYBh5IoIn3GWesAnr2TPxtI0c
	BofZJUd4H1Xwgew0V8P51+NwRpqLWDe5Dl7t/yTXkjIgpn2Zi04IWxI1LNvSaxDIf0tQCdakKIhe2
	186th7jqyU4dWHJiQKeQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZdBQ-00000001m4H-1P0s;
	Fri, 04 Dec 2026 23:59:21 +0000
Received: from out-152.mta0.migadu.com ([2001:41d0:1004:224b::98] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZdBN-00000001m3c-1lHn
	for linux-mediatek@lists.infradead.org;
	Fri, 04 Dec 2026 23:59:19 +0000
X-Envelope-To: linux-mediatek@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=jtC39olOd9vGOrHa5rNGscXmm/5c8nDBfVp/5Ma1g4k=;
 c=simple/simple; d=justthetip.ca;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796428754; v=1; x=1797033554;
 b=NSd9mBtvDFZ8XBxrste41MgT6WFLxn9DitvPWR0qSakt+PIfCRJGDORZmNJr5VSlXOtSQEvL
 7DCyGXkj4KW+fpbzaL5E6KC7aGVlVHzc12jQCf8dHDX0ezRDVNPsB18v0YnpvTpUEVdnDzoqXb0
 lmBGHjWLq6X2a0O8bgLo6HHqt+fIRQqvkkvt2QD6055bu5Vz5Ct+vs7QYc12ZCTmpbrNbj6WUUz
 jsarY/mBfSZaNujcGD9UOO7y56hvYvgQgGqDjPhn0Y0kcFGWyKt957umyQhw1pXCfNiHMrTjZHh
 d0N2O6dV84XAfcGkd4nW6hR2gO93wUtvYlZ1J0dE8Q73g==
X-Envelope-To: linux-mediatek@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id bcc9e79780d00bf3;
	Fri, 04 Dec 2026 23:59:14 +0000
X-Mizu-Trace-ID: bcc9e79780d00bf3
X-Migadu-Flow: FLOW_OUT
From: Devin Wittmayer <lucid_duck@justthetip.ca>
To: Zhi-Jun You <hujy652@gmail.com>
Cc: Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Ryder Lee <ryder.lee@mediatek.com>,
	Deren Wu <deren.wu@mediatek.com>,
	Sean Wang <sean.wang@mediatek.com>,
	Shayne Chen <shayne.chen@mediatek.com>,
	JB Tsai <jb.tsai@mediatek.com>,
	linux-mediatek@lists.infradead.org,
	linux-wireless@vger.kernel.org
Subject: Re: [PATCH wireless 1/2] wifi: mt76: mt7925: let the firmware handle TX block ack
Date: Fri,  4 Dec 2026 16:59:06 -0700
Message-ID: <20261204235906.40978-1-lucid_duck@justthetip.ca>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179639218196.50044.14470548991559937611.b4-review@b4>
References: <20261204020518.10166-1-lucid_duck@justthetip.ca> <20261204020518.10166-2-lucid_duck@justthetip.ca> <179639218196.50044.14470548991559937611.b4-review@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_155917_901024_AABB2A5C 
X-CRM114-Status: UNSURE (   8.63  )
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 04 Dec 2026 21:49:41 +0800, Zhi-Jun You wrote:
>> +	MCU_UNI_EVENT_BA_OFFLOAD = 0x2c,
>
> How did you figure this out?

MediaTek's vendor driver defines it and its three reports:

https://github.com/MotorolaMobilityLLC/vendor-mediatek-kernel_modules-connectivity-wlan-core-gen4-mt79xx/blob/7f93dfc5b08f/include/nic_uni_cmd_event.h#L2194

Tracing then showed 20261126 sending it, and 20260813 and 20261016
never.

>> +		dev->fw_ba_offload = true;
>
> Doesn't look right to set this with every event.
> Wouldn't this always be true with latest fw? Maybe set this somewhere
> during init?

With 20261126 it is, and the flag is never cleared, so setting it
again changes nothing. I keyed it on the event because that is the
firmware saying it runs block ack, with no version check.

For init there is one candidate. On a Netgear A9000 the capability
reply differs in one byte between 20260813 and 20261126, the first of
tag 0x48:

	20260605   0
	20260813   0
	20261016   0
	20261126   1

Two loads of each gave the same reply. I can't find tag 0x48 named
anywhere. If you or Felix prefer it at init, v2 can read the tag there
and keep the event as a fallback.

Devin

