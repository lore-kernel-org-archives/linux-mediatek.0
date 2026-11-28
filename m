Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04E7D606A321
	for <linux-mediatek@archiver.kernel.org>; Sat, 28 Nov 2026 21:17:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FUV6RDBW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=rfdeck.de header.i=@rfdeck.de header.a=rsa-sha256 header.s=default2609 header.b=NPXqXUUq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-Type:
	In-Reply-To:References:Subject:Cc:To:From:Message-ID:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hllTBQuf67E2Jxi983HTcEZ9APfdtVNwLgqKQWWR9IM=; b=FUV6RDBW+hVZVyWr+KiW6rk0ZE
	R+hJJKX0RyighY4kdZij6mEbzFQvQkodayK5TENXpwK9OMVVc03GBfvaXPjTBwJUTP4FYXPAlBskH
	UmJ2WkWZmLWDmLANL0WXsf+83zQrGLaRQ+YxOP6Ya2ccTcA//Qxb1coWZRkHdP1SLJfQS2lj/PBNV
	0CcLIbsc12wS9gCLllqpko+dy+WddevvGHx6ml2SznfOnOOX+iKYSrEH2Zl5EgnJGWQ1r5bM2vlh7
	rPp0wB2PyuSSpQr18oEMgd+Wvgx2ZosO0TCFmN1cBq4tScE6Id+qUWmqS0s9g/1urynew4E4kbE0c
	2LQsJMfg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXPni-00000001CX2-3W34;
	Sat, 28 Nov 2026 21:17:43 +0000
Received: from www226.your-server.de ([188.40.28.6])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXPnf-00000001CWM-1ZSI
	for linux-mediatek@lists.infradead.org;
	Sat, 28 Nov 2026 21:17:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rfdeck.de;
	s=default2609; h=MIME-Version:Content-Type:In-Reply-To:References:Subject:Cc:
	To:From:Message-ID:Date:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=hllTBQuf67E2Jxi983HTcEZ9APfdtVNwLgqKQWWR9IM=; b=NPXqXU
	UqyYZxlkSw++YsDWlHNNd/NHP3tJXoUS0z5QvFuJIuSR5Tt+qOuFeJtq+h3ZA+n4BhXnBLUxdJI2/
	iV98u6j26uHABI7M2rs6didAPVy+xluO3aWoiX29J6UwSzjE/BBa8CYwmmwKDafB9nabcAO+oAx8x
	nL0O2l0eQdGXJTj5RfOSAW9qjzsNW2jsfSbgH+yPExKYff8UarxqMBl1Rqk4WV5uIsvu9RCyRPbK0
	9rOJyVeIG7DQbvzHJz8gfr0mkyYKG4bKljDixUF44LnwZZ1BEqxAZPt1IVwhI8OYbHKH2bQ1ZAf62
	R8wtReb+uZQCxoy+RrR5h/SDt0vQ==;
Received: from sslproxy03.your-server.de ([88.198.220.132])
	by www226.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <martin@rfdeck.de>)
	id 1xXPnZ-000HSb-2R;
	Sat, 28 Nov 2026 22:17:33 +0100
Received: from [192.168.0.32] (helo=mail.your-server.de)
	by sslproxy03.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <martin@rfdeck.de>)
	id 1xXPnZ-000A5m-0z;
	Sat, 28 Nov 2026 22:17:33 +0100
Date: Sat, 28 Nov 2026 22:17:33 +0100
Message-ID: <20261128221733.Horde.bchNgALIycFe6w11dQo08_6@mail.your-server.de>
From: martin@rfdeck.de
To: Devin Wittmayer <lucid_duck@justthetip.ca>
Cc: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>,
 Ryder Lee <ryder.lee@mediatek.com>, Shayne Chen <shayne.chen@mediatek.com>,
 Sean Wang <sean.wang@mediatek.com>, Aaron Beckendorf <albecken@mtu.edu>,
 linux-wireless@vger.kernel.org, linux-mediatek@lists.infradead.org
Subject: Re: [PATCH mt76-next 0/4] wifi: mt76: connac: honour more of
 radiotap for injected frames
References: <20261104142737.186484-1-albecken@mtu.edu>
 <20261128194156.112602-1-lucid_duck@justthetip.ca>
In-Reply-To: <20261128194156.112602-1-lucid_duck@justthetip.ca>
User-Agent: Horde Application Framework 5
Content-Type: text/plain; charset=utf-8; format=flowed; DelSp=Yes
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
X-Virus-Scanned: Clear (ClamAV 1.4.6/28194/Wed Nov 25 07:26:59 2026)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_131739_712558_09C4B297 
X-CRM114-Status: UNSURE (   7.65  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Devin Wittmayer <lucid_duck@justthetip.ca> wrote:

Hi Devin,

thanks for picking this up so quickly. I tested the four patches on
top of Aaron's v2 on an MT7921AU (USB) with Ubuntu's 7.0 kernel
(7.0.0-43). Both applied without fuzz; only mt76-connac-lib was
rebuilt. Receivers were an RTL8812AU, RTL8814AU and RTL8822BU (rtw88)
and an AX200 for the GI, LDPC and STBC flags. 50 frames per run, to an
absent unicast address or to broadcast.

- Unicast data on 5 GHz (channel 36, 80 MHz): VHT MCS 7 and 9 at
   80 MHz, HT MCS 7 and legacy 6 and 24 all arrive at the requested
   rate, with about 15 copies each since nobody acks. With Aaron's v2
   alone none of them reached the air. A kprobe on
   mt76_connac2_mac_tx_rate_val now fires once per frame; before it did
   not fire for these frames.
- Unicast data on 2.4 GHz (channel 6): HT MCS 7 and legacy 6 and 54
   at the requested rate instead of 1 Mbit/s.
- Legacy broadcast: 24 and 54 on 5 GHz, 2, 11 and 54 on 2.4 GHz, as
   requested.
- HT MCS 7 broadcast with short GI, LDPC, STBC and all three
   together: the AX200 reports each as requested, and unicast STBC too.
   Short GI with VHT I could not check: the rtw88 receivers always
   report a long GI, and the AX200 did not decode the VHT frames.
- No-ack unicast: exactly one copy per frame, retry bit clear, against
   about 15 copies without it. I saw no RTS to the injected or an empty
   address from the MT7921AU, with or without no-ack, so here patch 4
   shows only in the missing retries.
- With the stock module unicast data is still not sent and broadcast
   goes out at 6 Mbit/s.

Tested-by: Martin <martin@rfdeck.de>

Martin


