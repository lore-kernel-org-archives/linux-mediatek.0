Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB3EC606A333
	for <linux-mediatek@archiver.kernel.org>; Tue, 22 Dec 2026 14:06:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Y4qZKmE1;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bkWzKwhl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:Cc:References:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=LBrSKqS9q2egjqkdPNoWjvxJ/e5JIoNuWFFbrpistU4=; b=Y4qZKmE1HVzJOh
	nEAuNNHfFCgXPC87bC6jwOQppiDkTfNyT8KfHYWVbNHO5h/z0xBEBKjjfNfbVF/Vv/jOB4D5qHUR9
	yzy0WxrBgFZQdUo4l6GUDixgnHXsJ7zjfNfdtx2LTizLTeW7end8/PvETmeIy4V782c+IO7q7W4Rm
	D5N9Skj2ZxmeumCJjlpozbaBzF8lESdnZc5mE3ve1TyqBYhbizm2q5RUAyW+CCrAaxLG2Ppd3CDgp
	F/hp4pmjRp5IKDqmVcoC7J/5/SH0tcxOCE8pdo0PwMu1qJxhiT6tgJaPr+TPGZj4W4jmvhrEABfv0
	F8nM8sW0+n73AXs/izhw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0Ve-0000000Apkx-1E1U;
	Tue, 22 Dec 2026 14:06:34 +0000
Received: from mail-lj1-x233.google.com ([2a00:1450:4864:20::233])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0Va-0000000ApkX-3stD
	for linux-mediatek@lists.infradead.org;
	Tue, 22 Dec 2026 14:06:32 +0000
Received: by mail-lj1-x233.google.com with SMTP id 38308e7fff4ca-3b035644debso7420601fa.3
        for <linux-mediatek@lists.infradead.org>; Tue, 22 Dec 2026 06:06:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797948388; x=1798553188; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:cc
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LBrSKqS9q2egjqkdPNoWjvxJ/e5JIoNuWFFbrpistU4=;
        b=bkWzKwhlbBlw3mXT6mqbN3o9V0xodOf0MyJi9i0AgB5of40T6J5Gq5mSF5Enlp1CBE
         u9yvTDOxlHq0G+cSCCn0P6hN/m2EHoM2/1nHFkvLtlfWdep5kn4Pdc24HFs8sFtQBMla
         nXk8XQpl0Nm1hNluSwGsWM3LcjfH2RCLD0GkQYNyFcACwQTOm7fbRmRpkWEQ7vJ4s1Ux
         Bm7nb0mZ1tUG9VW/3Dimg65Vg9YYgdk+ZK2oEvKUyk+0oOuShppAV3oqztEX1f306+g0
         bWonjyfCmS29gGPjqOqnsEawUlB2KxV4C6y+W9SaXNKF9X9SAc6qmVY6vx0V8bCsvqDh
         o8vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797948388; x=1798553188;
        h=content-transfer-encoding:content-type:in-reply-to:from:cc
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LBrSKqS9q2egjqkdPNoWjvxJ/e5JIoNuWFFbrpistU4=;
        b=vYX2qlkD33XeT5kSm/pquRbuulKAep4/EuYkpz658pkWOCQYhmBwcRe7WdnBB0aQcr
         5OzdTuwVWW3yorVVPGbea0Q8hnNPx6tbYXBWaiDALJQZHLs+/ddQcqUzD/gj7yh80gQM
         hB5J0UvEO2hpghBs+UrY+VIg29DyznmI6xKWeEOvgZPj2ll3vt4kHyA66T5Tae20zlh4
         mOFx+fV8BnXcNE3WhS3Ga1UJUvPHjh2ivlOyXLFdPX8ckUVJiz8M8j4ZCBo/bvYmRqFq
         cbAoTFUAuc3B09LsFGdOaslprLmpfnldkcqcKi33InHscdzCeE/rHOhYU55L2jW5zRhm
         5pmw==
X-Forwarded-Encrypted: i=1; AL+hErFPB60gFh8SLK6PPIz7DoBKxn6W52BMg3vvMkJnFgUb35klS3BOLVqij0KRNPtGz3mGxEdbfpoz6PQcHnpVEg==@lists.infradead.org
X-Gm-Message-State: AB4q+uHF6M3n38ETMe3jmSKV44oB338kr7IewqEWUtw8kFSJsNI5t/Eb
	pTBgCY3KM/EACzQLpQZ5s7v9QebMKC005JSBAFyBG5n5BUqIxt92OUpvnz3Wf7Wa
X-Gm-Gg: AZFdTZdnSK0uDXsLf2Vj0HaDtAD9aWix/u6x2+cAoDTvkV0BlD+0C2IU0IiP6Pt2qcl
	48Pwq5TRmmJ5F40+QtF2N3Za70MtVbZPxHS1o7S5cjc3qeOMXhmC6zE6xPOE3vyCCc3m4ZgqBRf
	g1P74keOVL0qwQ6tQgMgxwYjwxJ+yBfYAngkdwzsalJ2UyFe09gZWE3Ewq34TU3RaOhmr+8JRkd
	Fb+9qY7xzSViz2tfPbcqls0a6I7hCycMtb12o/4MWX3wW7kQQS4SvfMW3ioQ29wmG6kPAGA4Cp5
	7rmWERq1qzhDra8u5em8DTsXCrrZtBdhrVv7PzINGwuZUFLfKlWxdZojUvRPCcuEkxuJR03BtcT
	izWMKIMcArCfTML/N+WV+WPq/BkylkngkjIfSdE1/6qmwQBFkvOaYwNSTw9FuCWTemUSfDb4IQW
	lhJaHBJ1CLrH7V3NK+/90FW2/TjgqYEMFJsOWA8ExjQGdZhvdS4KoaACpcWS2Xn6cl1cPcC28rr
	Wy3hoLdxpTvusK8SGldu8bjIoGqGZdKxQU2hJ3lm+TPJUcxg4IjU+SJui31vXjfTvsd4z/Uio8Z
	vBWgZHOQYzTyvRvBDj+TTS2gx4STqHB3wZsEurnXJbwzbVKFxexwYkfvGaXfRqHJ24B40xFIoCo
	goWNwyFMApfIrXGe6lN2fU6u93KQ8q79Te710ok6wgl48
X-Received: by 2002:ac2:4bce:0:b0:5c3:aa1a:5200 with SMTP id 2adb3069b0e04-5c5a3d09ff7mr591327e87.30.1797948388001;
        Tue, 22 Dec 2026 06:06:28 -0800 (PST)
Received: from [192.168.5.5] (95.56.156.142.dynamic.telecom.kz. [95.56.156.142])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c591da08d2sm1220613e87.19.2026.12.22.06.06.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 06:06:27 -0800 (PST)
Message-ID: <92b2a5f3-508b-4f31-835a-3bcba8865743@gmail.com>
Date: Tue, 22 Dec 2026 19:06:25 +0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: Incoming BR/EDR ACL links never get EDR packet types; A2DP
 stutters (MediaTek MT7922 0e8d:e025)
To: Sandeep Datta <datta.sandeep@gmail.com>, linux-bluetooth@vger.kernel.org
References: <CABMMkDOX1Q92yq98+Jhr9D+VgrC128bcY13cvA-KhC5r6x5ZNA@mail.gmail.com>
Content-Language: en-US
Cc: chris.lu@mediatek.com, linux-mediatek@lists.infradead.org
From: Alexey Zagorodnikov <xglooom@gmail.com>
In-Reply-To: <CABMMkDOX1Q92yq98+Jhr9D+VgrC128bcY13cvA-KhC5r6x5ZNA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_060631_009341_F6B3F14D 
X-CRM114-Status: GOOD (  20.70  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-3.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

I can reproduce this on an MT7925, including with the latest firmware in
linux-firmware.

Note: an AI assistant (Claude) did the HCI analysis and helped write this
mail. The numbers are from my hardware, and I confirmed the result by ear.

Setup:
   Laptop:     HP ZBook Ultra G1a
   Controller: MediaTek MT7925, USB 0e8d:8c38 (btusb/btmtk)
   Kernel:     7.3.9 (Manjaro)
   Userspace:  BlueZ 5.88, PipeWire 1.6.12, WirePlumber 0.5.21
   Remote:     soundcore V20i earbuds, A2DP AAC 48 kHz stereo

 > Incoming link (remote-initiated, bad)

Same here: Connect Request, Accept Connection Request (role: central),
Role Change, Connect Complete, Max Slots Change (5), and no Connection
Packet Type Changed event. On an outgoing link the event arrives about
25 ms after Connect Complete, with packet type 0xee1c.

I played the same 8 s test signal in each case. It needs about 375 AAC
packets. Latency is from ACL TX to Number of Completed Packets:

   link      firmware        packet type cmd   packets  median p95
   incoming  20261016233221  none                  152  444 ms  475 ms
   outgoing  20261016233221  at creation           376  5.6 ms   13 ms
   incoming  20261016233221  sent on live link     377   54 ms  113 ms
   incoming  20261126113256  none                  152  448 ms  478 ms
   incoming  20261126113256  ~0.5 s after connect  377  5.8 ms   13 ms

The command is Change Connection Packet Type with 0xcc18, as in your
test. Each time, the controller answered with status success and 0xee1c,
and the audio recovered without a reconnect. In the 54 ms case the AFH
map was down to 20-38 channels, which may explain the higher latency.

 > 2. If the former, would dropping the hci_ver < 2.0 condition (always
 > sending Change Connection Packet Type with conn->pkt_type for incoming
 > ACL links) be acceptable?

I see the same condition in hci_conn_complete_evt() in current mainline.
As a workaround I run a small userspace service that sends the command
about 0.5 s after an incoming connection. That fixes it here.

On 11/23/26 21:33, Sandeep Datta wrote:
> Hi,
>
> Note: this report was written with an AI assistant (Claude), which also did
> the btmon analysis. I ran the tests on my hardware and confirmed the results
> (the manual packet-type change fixed the stutter), but please treat the
> kernel-code statement below as unverified.
>
> A2DP to a neckband headset stutters badly when the headset opens the ACL
> link (its normal auto-connect at power-on), and is perfect when the host
> opens the link. The difference is the packet types the link may use.
>
> Setup
>    Kernel 7.0.0-43-generic (Ubuntu), BlueZ 5.72,
>    PipeWire 1.0.5 / WirePlumber 0.4.17
>    Controller: MediaTek 0e8d:e025 (btusb, btmtk), BT 5.x
>    Remote: "Harmonics Z7" neckband earbuds; LMP features include
>            EDR ACL 2 Mbps,
>            3- and 5-slot EDR ACL; no 3 Mbps
>    A2DP SBC 48 kHz joint stereo, bitpool 2..38, identical in both cases
>
> Outgoing link (host-initiated, good)
>    < HCI Command: Create Connection (0x01|0x0005)
>            Packet type: 0xcc18   (DM1 DH1 DM3 DH3 DM5 DH5, EDR not excluded)
>    > HCI Event: Connect Complete (0x03)  Status: Success
>    > HCI Event: Max Slots Change (0x1b)  Max slots: 5
>    > HCI Event: Connection Packet Type Changed (0x1d)
>            Status: Success   Packet type: 0xee1c
>            (2-DH1/3/5 allowed, 3-DH* not, BR DM/DH 1/3/5 allowed)
>
> Incoming link (remote-initiated, bad)
>    > HCI Event: Connect Request (0x04)
>    < HCI Command: Accept Connection Request (0x01|0x0009)  Role: Central
>    > HCI Event: Role Change (0x12)  Role: Central
>    > HCI Event: Connect Complete (0x03)  Status: Success
>    > HCI Event: Max Slots Change (0x1b)  Max slots: 5
>    (no Change Connection Packet Type from the host, no 0x1d event)
>
> A2DP media on each link, same stream, from btmon's Number of Completed
> Packets latency and the TX timestamps of the media channel:
>
>                                  incoming link      outgoing link
>    TX completion latency median  385 ms             14 ms
>                          p95     677 ms             47 ms
>                          max     912 ms             75 ms
>    media packets/s               ~19 (gaps <=480ms)  ~54 (steady ~19 ms)
>
> Test: on a stuttering incoming link, sending by hand
>
>    hcitool cmd 0x01 0x000f <handle lo> <handle hi> 0x18 0xcc
>
> (Change Connection Packet Type, same 0xcc18 mask the kernel uses for
> outgoing connections) returns Command Status success and a 0x1d event with
> 0xee1c, and the stutter stops immediately with no reconnect. Doing this on
> every incoming ACL Connection Complete (small userspace daemon on a raw HCI
> socket) fixes the problem completely.
>
> As far as I can tell, hci_conn_complete_evt() only sends Change Connection
> Packet Type for incoming links when hdev->hci_ver < BLUETOOTH_VER_2_0, so on
> modern controllers incoming links are left with whatever packet types the
> controller picks by default, and this controller apparently doesn't enable
> EDR there.
>
> Questions:
>    1. Is the host expected to set packet types on incoming links, or should
>       the controller allow all supported types by default (i.e. is this a
>       MediaTek firmware issue)?
>    2. If the former, would dropping the hci_ver < 2.0 condition (always
>       sending Change Connection Packet Type with conn->pkt_type for incoming
>       ACL links) be acceptable? I can test a patch on this hardware.
>
> I have a full btsnoop capture of both cases and can share the relevant parts
> (link keys redacted) on request.
>
> Thanks
> Sandeep Datta

