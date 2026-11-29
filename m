Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28FAE606A31C
	for <linux-mediatek@archiver.kernel.org>; Sun, 29 Nov 2026 22:27:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=M5/SciRK;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EshM1vSu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:MIME-Version:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=fD5caisIBOkJT35m9i1dXRD1ltB3smMGgGDQSIscmj0=; b=M5/SciRKkH7W4YQYbrp8bgc3XR
	drsqnIQMcXJXQrN2iG6yyafghgUvBU+DDXgFzRjjpJ3GzCKZOKmxWksOPETdE9TpFf+qJbrrRgDzq
	lIc8BaYnAC9xOHIvQwRCFPtC+uxuoblBxLXZKvt8VI4j7iOFkNj5K+96IsrU0U9WHo/1roa5JF5K3
	KDwW8Y88WWZ0niKwVmdXmvfhAznd8JbUAiyxO96PFraJBqeJP/aUX7JvUvyVZ00xEx5AANOST+lPd
	z5J7w/+nm1AyLWV3vUvWzlEFTmgHDs5BvjvEpavrt/gfPDKpYo93jDAraQCpGgWIlw0JzOqR1A06n
	ATeec/Kw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXnN3-00000002Y10-1QGJ;
	Sun, 29 Nov 2026 22:27:45 +0000
Received: from mail-pg1-x534.google.com ([2607:f8b0:4864:20::534])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXnMz-00000002Y0Q-3ARm
	for linux-mediatek@lists.infradead.org;
	Sun, 29 Nov 2026 22:27:43 +0000
Received: by mail-pg1-x534.google.com with SMTP id 41be03b00d2f7-cddac941ed1so4331330a12.2
        for <linux-mediatek@lists.infradead.org>; Sun, 29 Nov 2026 14:27:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795991260; cv=none;
        d=google.com; s=arc-20260327;
        b=EH61KYFbC/gIIR/woUE5WxlmfafdhhTi2p7Y7ldQQ+GUupPrUljWoe7W4Kp9hGPf2Z
         TwipMMvQ7NVLA0lt9FAdW/mohvw0RdYaFEc+mqKV0uSD29NXZzjAUrNi2eRLiujoI5Gw
         aEy9qmUy0+lIH0sIBNWMoJ0pz//tWtYbZqODBgJMn7QwK2SJ1JJAbyELsHHE/QF9/4j2
         b6aOeCJE8Y3c5m6TL5xOpRBU9tXkmZaDHmkibvKSM0EwvGblGZoVDjni0Gf9PQMDFkC7
         mk4AHyCo3vAqHwF2TcERds1B9qyulMm8iV7W1j1JL9tgjQqIPUuwIyEuOElonjrHlncZ
         NSRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=fD5caisIBOkJT35m9i1dXRD1ltB3smMGgGDQSIscmj0=;
        fh=4QonyRMH39B7ur1hitCmRDRgvYeohLJyYyh0/ZBmqSo=;
        b=tBvq2/BGhOl9Z9XnRA33YWfYUj265E7KfWWjGqCpqoL1sO61piaLEb9fRnPzAYVJny
         U5GtB1LSUN+XYp/wwO33qcU6vn8RKjmFQaJl3K0KPa6GJir6pWpODVKaCA8AGUcQ9sXr
         tTm/rGq9mVa39sRuULuWfzdfYn6G8+YzOq7lVF7b90V3jLwsRBE1pPr+hnT0RW5y7Iz6
         /+i05lXKpvtEXcXJ/IpkMSNSpBZyaX/O2hp6uzUWMXH4vg7lRIVQA9yNFVoYiH1k8RY5
         YPRRtnwQv3uJQPT1I9eb0rW7aDCOxL/c+t2/5UJkzzW2PXpx9++k3vvRh6ZqWYrQdI/I
         RfPQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795991260; x=1796596060; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fD5caisIBOkJT35m9i1dXRD1ltB3smMGgGDQSIscmj0=;
        b=EshM1vSuTzIR+Z2kguSe4AI+P/Id/151VHF0wrPCN5Vgq2PJDq8rpgQm8HY7D27Tyj
         cIO9XpIB3I+5jCAbBja9+stQOXjeH/mIVWboGB32s34wdlQc5ihX7GmeV78XzNBR0D73
         6Ks/SKGP/R0IEzBF6k2MObkYaPyHaGHz4B2quHiaCAAel8/HPcVDcziAhRT2Z9ujZLlW
         zWhzBMcDoTchEdfwg0JtaJiTfTuhAKp2YSHbop+8WwN2dXdLvyUizIXFTRDsBzTkv0dp
         KLHF6rp5UT+fOhfC/YmeFGMyoTxNSMSLWgK4xVHJOZbQvOT4IMRvgzxfhIs3p6u8hEqW
         zy0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795991260; x=1796596060;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fD5caisIBOkJT35m9i1dXRD1ltB3smMGgGDQSIscmj0=;
        b=OalNnv2R0uNfOVeh+ipylhzlZSW+VPaQUDbHo/IAMr5wl9FpjRG50T6NEG7TzaTsJ9
         PPdBrzPBOkuXJU9Le+drefT0kb1uVx9LhNBR7vsmaxaN+SVfAMX2hoQnZufliptRWQw1
         hFf1cD2u79ursOypr1th/11HXpIVcg9iB9Nwm+AUf6djj6fAEp+0x897NyGKpbIhZfNQ
         cSVpX5Jc0g4pN5rXRTFALOvmYvl+MpMNjdcOyVgtg1cUs/CWxaypp/bmHXd8K7daA9es
         s5/xj9BtV8p6JFVTl9VJMpA4PUlKucnV+0+GDe91/sxFcMWvXVDBLC7vCfeLxZpx+m/C
         ZxVw==
X-Forwarded-Encrypted: i=1; AL+hErGzXLNtoXUe0dPrTKL1Cj1zwed8mdCb5n59MVKO6LJuVECGFJeRYtA1xETZ8eeLbRVPq5ZcWduA5CU5ECiuRw==@lists.infradead.org
X-Gm-Message-State: APuU4Z+rcCbkSRtakTeNSHwra1V51zcLjGQ37EdD1zMCUrusD2JtQavb
	5h2J1rmyPiCt2mVNUrYopDZMPXE/UfRuUPYguVQHkl52C4/Fw5CoFJMJmyShDUdJCvagBRsEuBF
	tPT51JU/uW4NRDnHrUlyxLXCnNvQHM2E=
X-Gm-Gg: AZFdTZcu2XZck/Ec4vs1A+XbnJ/rilEBpVL11G7T3eVF52w/AzZ6FVuhlhxHatfgtZf
	b1sVMEhmRpUSqaTgdAxSQgpYFQjByziXBBQ9Zwl+ZoGBS74nkBHKaEL8SQ6Zd9pfOKhVeWNqv9M
	zlsxR9qa6uw6DR0+h8U4Yr36HeGyfOILk4dkFVrSnDhfAT8QvfR4qGVqHkuugJP2wNKBmH4wnun
	HPQGmQTcvON+AqbVpk2/EyinRdDQuICHdh/7RnmaxvgJle+Xi34CRouStjddIv+xT9wZwfF/ZLq
	jueZrRF+LBNRagiZlZiB+TBD+0WJ2aJO0lAQIYrS6JCcnQpjb7nJs4UVFrOPDhADkyoWtnq+Gde
	rlO4x4eOgSeuDl9TxkcmjaJL6oOCzU+ou/LdBw47AwIIdgdZTQmwuRlpazH8=
X-Received: by 2002:a05:6a20:7345:b0:3fa:df2d:d3dd with SMTP id
 adf61e73a8af0-4014c757eedmr31821624637.20.1795991259529; Sun, 29 Nov 2026
 14:27:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Chris <hoopyfrood42@gmail.com>
Date: Sun, 29 Nov 2026 17:27:26 -0500
X-Gm-Features: Aa3M54oeuJPXB4v1Hr_tutvaXL-NwbQAZEUKOVv0vLgK00zg8NwHbit91kldEBQ
Message-ID: <CAHaeJsRN0D4DEjBxEW=6No6ncbMzp8OFa62T5dciSfA7t1PzCw@mail.gmail.com>
Subject: MT7925 (USB) in monitor mode: group frames delivered with their
 802.11 header replaced, no FCS error flagged
To: michael.shih@mediatek.com
Cc: linux-wireless@vger.kernel.org, linux-mediatek@lists.infradead.org, 
	Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, Ryder Lee <ryder.lee@mediatek.com>, 
	Shayne Chen <shayne.chen@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
	Deren Wu <deren.wu@mediatek.com>, lucid_duck@justthetip.ca
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_142741_816178_3AB6C95E 
X-CRM114-Status: GOOD (  22.38  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Subject: MT7925 (USB) in monitor mode: group frames delivered with
their 802.11 header replaced, no FCS error flagged

Hi Michael,

One more MT7925 observation, from receive this time. I use the chip
mainly as a passive monitor-mode scanner. Now and then it delivers a
run of frames whose first 24 bytes (the 802.11 MAC header) are wrong,
while the rest of each frame looks right and the FCS error bit is not set.
I caught one run and compared it byte for byte with the same AP's
whole frames.

Setup

- Netgear A9000: MT7925, USB 0846:9072, mt7925u. Firmware: WM build
  20260605184805, from linux-firmware 20260319.
- Kernel 7.0.0-43-generic (Ubuntu). The mt76 modules are built from
  that kernel's tree with our local patches: the survey busy-time
  change from the earlier thread, the survey channel fix, the UNI
  event TLV fix, and the EHT radiotap headroom check. The only one on
  the receive path is the headroom check, and it acts only on EHT
  frames. These were legacy frames. The same thing happened on an
  older build with the first version of the busy-time change.
- Monitor interface, flags "fcsfail control otherbss". Frames with the
  FCS error bit are delivered and flagged, and I drop those. Locked
  on channel 44 (5220 MHz).

What I see

A weak AP, received at -88 to -90 dBm, sends encrypted mDNS multicast
(FC 08 42, DA 01:00:5e:00:00:fb, CCMP key 1). It sends three frames
per cycle, of 220, 563 and 578 bytes. On 2026-11-16 I captured this.
Times are from the first frame; PN is the low two bytes of the CCMP
packet number.

Whole frames. In each, bytes 0-23 are FC 08 42, Duration 00 00,
DA 01:00:5e:00:00:fb, the AP's BSSID, the source address (SA1 to SA3
here) and the sequence control. Bytes 24-31 are the CCMP header, for
example f9 e7 00 60 03 00 00 00 for PN e7f9.

  0.000 ms, 220 bytes, SA1, seq ctl 50 cc, PN e7f9
  2.974 ms, 563 bytes, SA2, seq ctl 70 cc, PN e7fb
  4.079 ms, 220 bytes, SA1, seq ctl 80 cc, PN e7fc
  5.075 ms, 563 bytes, SA2, seq ctl 90 cc, PN e7fd
  5.822 ms, 578 bytes, SA3, seq ctl a0 cc, PN e7fe
  6.823 ms, 563 bytes, SA2, seq ctl b0 cc, PN e7ff
  8.573 ms, 563 bytes, SA2, seq ctl d0 cc, PN e801
  8.818 ms, 220 bytes, SA1, seq ctl f0 cc, PN e803 (FC 08 62)

Then, after 2.6 ms in which PN e804 to e807 never arrived, these 13,
in the order they were delivered. In each, bytes 24-31 are a correct
CCMP header, xx e8 00 60 03 00 00 00. Bytes 0-23 are copied exactly:

PN e808, 11.452 ms, 563 bytes:
  27 00 00 00 ea 04 80 04 7a 06 80 08 22 10 e5 14 77 06 80 00 00 00 00 c4
PN e809, 11.571 ms, 220 bytes:
  00 00 00 00 22 12 00 00 00 00 00 33 01 22 01 1a 02 00 01 a1 2a 00 00 48
PN e80a, 12.322 ms, 563 bytes:
  2a 00 00 00 e4 04 80 84 48 06 80 08 22 10 e5 d4 bf 06 80 00 00 00 00 c4
PN e80b, 13.075 ms, 578 bytes:
  00 00 00 00 22 12 00 00 00 00 00 4a 00 74 02 1a 00 00 01 c8 2a 00 00 28
PN e80c, 13.317 ms, 220 bytes:
  00 00 00 00 00 00 00 6b 22 12 00 00 00 00 00 b2 00 62 00 1a 00 00 01 96
PN e80d, 14.070 ms, 578 bytes:
  02 00 00 00 2a 00 00 68 eb 04 80 44 5b 06 80 08 22 10 e5 f4 a5 06 80 00
PN e80e, 14.318 ms, 220 bytes:
  0c 46 00 00 00 20 01 d0 22 00 00 48 6e 59 00 44 be 06 80 08 22 10 e5 14
PN e80f, 15.073 ms, 563 bytes:
  22 10 00 00 b5 06 80 00 00 00 00 84 84 06 80 26 00 00 00 60 05 96 22 88
PN e810, 15.821 ms, 578 bytes:
  82 88 00 00 2f 63 6c 6c 0f 32 42 de a0 01 1b 6d 06 dd 2d b9 9b f1 0c ed
PN e811, 16.068 ms, 220 bytes:
  00 00 00 00 00 00 00 1c 05 04 e5 84 72 06 80 84 72 06 80 88 ae 5d 00 00
PN e812, 16.823 ms, 563 bytes:
  51 98 00 00 74 55 8d 76 5c 4b e5 31 0e da 29 05 06 85 5f 23 9e 27 73 66
PN e813, 17.572 ms, 578 bytes:
  93 f9 00 00 09 b8 1a 98 45 9f 03 3f 7c 6b 61 bf 7d 1e 3b 4c 11 84 69 54
PN e802, 18.573 ms, 578 bytes:
  95 32 00 00 e2 37 ed 03 11 bc 7d 03 b1 2d 85 c4 b7 51 75 3b 13 94 d4 82

After that, other BSSs' beacons arrived whole.

What I can say from this:

- What follows the header is right as far as I can check. The CCMP
  headers carry the next PNs in sequence and the AP's key ID, and the
  lengths follow its 220/563/578 pattern. I can't decrypt the bodies
  to check them.
- The radiotap header looks like a normal frame's. It is 56 bytes,
  with the same present words as every good frame and Flags 0, and
  signal -88 to -90. It has a Rate field and no MCS/VHT/HE/EHT field.
- Bytes 2-3 (Duration) are 00 00 in all 13, as in the genuine frames.
  The other 22 bytes are not the frame's, apart from a byte here and
  there that matches by chance.
- Some of the replaced bytes look structured. They repeat words such
  as 06 80, 04 80, 08 22 10 e5 and 22 12 00 00. Others look like
  ciphertext.
- One frame was reordered. PN e802 was not delivered in order: it
  came last, about 10 ms late, and was replaced too.
- Nothing else was delivered while the run lasted.

A header damaged on the air should fail the FCS, so I think it is
lost after reception: in the chip, the firmware or the driver. I
haven't traced it in mt76. One guess is that the MPDU's header part
of the receive buffer was not written and still holds older contents.

How often

Almost always on channel 44, where this AP is. On 2026-11-14 I saw
27 such runs in about six hours. From 2026-11-16 16:40 to 11-17 01:12
I saw 83, often about a minute apart (17:00:43, 17:01:43, 17:04:43,
17:07:44, 17:08:44, ...). Each run makes up to a few dozen "devices"
out of the garbage addresses, which is how I noticed. Addresses from
the other runs are made of the same kind of bytes, including pieces
of the addresses in this AP's frames and of 01:00:5e:00:00:fb. I
drop nothing but FCS-flagged frames, so for now these go into my
device list.

Questions

1. Can the MT7925's receive path deliver an MPDU whose MAC header was
   not written, or was written from another buffer, while the RX
   descriptor, length and body are right? Is this known for
   group-addressed protected frames, or in monitor mode?
2. Do the replaced bytes above look like RX descriptor or RXV words,
   or another frame's contents? That might show where they come from.
3. Is there a bit in the RX descriptor that would mark such a frame,
   so the driver could drop it or flag it? For example, a
   header-translation status, or a field I could check against the
   header.

I'm happy to test firmware or driver changes. If it helps, I can add
a debug print of the RX descriptor for frames like these and send it.

Thanks,
Chris

