Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10423606A31F
	for <linux-mediatek@archiver.kernel.org>; Tue, 29 Dec 2026 20:05:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jLpzl8p3;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rWtpwkRe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:MIME-Version:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=/cb3go+0U2HMrVkDVRoL0AjJi+NfPiugZ2AGwwYgxbs=; b=jLpzl8p3vPy9Pn8x0FjFSiED3r
	FUxd2mVBtfHUd2CQvDDeoZmzjkAxfQ5045LYjUD4scySbGCszGJjmAI4a1naQeCv+Eg+erGVH+yV3
	l5/XTz6bqOc/XtcrmOojTAaXZNn7Akve6KP9G1PufgPkvoor7GZfJx9AdOj8wlQcClJkoH67j7g1O
	agqdNi7yrx0+fnC13hB9giUZot1TfO/HMdY8I9kzieTug31kZAvbpRKl/kI8CMyqKbn4JEmLnGkFp
	NKrS7a1xH5JuRbgWNXq4s7SWjaeHeYP999rTsIJJ7BZnp8XkJUgquHl8BBUi6lWfLwlO+MOyQ4LSN
	qC+Gsprw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xidSC-00000004WAx-2FEZ;
	Tue, 29 Dec 2026 20:05:52 +0000
Received: from mail-dl1-x1235.google.com ([2607:f8b0:4864:20::1235])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xidS9-00000004WAa-1y2b
	for linux-mediatek@lists.infradead.org;
	Tue, 29 Dec 2026 20:05:51 +0000
Received: by mail-dl1-x1235.google.com with SMTP id a92af1059eb24-1b546061d58so593964c88.1
        for <linux-mediatek@lists.infradead.org>; Tue, 29 Dec 2026 12:05:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798574748; cv=none;
        d=google.com; s=arc-20260327;
        b=Adk2eUq+O23MxQKKM0EKw8lyOptPwG4BEE28ILSCdtfH2+yetTgR2JAmPkUdKq1Btl
         uV9sh2F8jXltRc2x/Wet9lGXx1OGz5tRzA8mtHOu1jJ9gcKxx6iomkXIgyTg8bQSAQS6
         RJqaKEWPDU6QxL73SSv2bX6K7yeYRd3rtoDu3+Zl4F2kgAf0edPkweBjb8t0IibOJald
         m4PLFhv3TrRWfX9iLd9u+VJqG9iSHldY+9m1w7BemThvEG/RR4rYDtYJCwjHMKysgr6o
         lf3rsDY+8IQlctaw5LLOdV82mxJAA0h00hB2xoKqYC+mFf8AVPD0WC+8c/uudn+kKXrD
         jHdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=/cb3go+0U2HMrVkDVRoL0AjJi+NfPiugZ2AGwwYgxbs=;
        fh=g5wxWu71OATSWVBVMHaCbOHwTrpqcSXsFb+Uppf2Te8=;
        b=OfXM6RJoffrP0BUpbTPvBq6Im5XZgPgIvi27LsnZwLXEibbMC8kmDaJovibzEeJRqP
         qCBT58yntVMh/1yT1ImDlaVHJrYgYcE0TqrXe6xCdl2Lyqi8qloneBxVg7wLUZEE47X7
         qlzjUg29LNJYJX3bx8GNmIgY0nyCGzPMNEvw0C8AV5BwcW2t3SMZiQG4ap59nLgw2WA/
         othqlMw+UweLEmPfevU7oBLlfgZmcoJErHuQnd3q1TGRWPI5TVs8QYCgvrTVadFtDVM9
         +drMSX78KF0/zbi8hPOQ/xk1MpN1v/Xmb6yefKxiEmACr1dftAZU7A5aBA0ac4zGxnHn
         nDfQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798574748; x=1799179548; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/cb3go+0U2HMrVkDVRoL0AjJi+NfPiugZ2AGwwYgxbs=;
        b=rWtpwkRejhy90G8FIxChl9sX4KirPoiHvFkVlXZgaXZbyaB4uxaDfWKh36FUmKyJVz
         mYY/He+vAHGQBcmxr26dU8n8Dz3ibCddqY61br5pWeQQMxOuilio+IQ1eVC58ZQq18bq
         s24UdTccGti2wxeeiXm5MBvAI+rJ7NOJnFqUHw2hiMARIlrq8Jmag8QF20s5URDy+KCP
         vByr8leQQ69Fgf7nJyAtuaXMeH6nDwAbS7pOgx5AAOirsXIclwX+TfEazTVR6O9O6I8+
         1irpxhmJbYyCjI9vClMI2wxmseENFE94ZU6vFLBRg7TxROtCUsUKO6rICur93xL+qK3P
         8fgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798574748; x=1799179548;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/cb3go+0U2HMrVkDVRoL0AjJi+NfPiugZ2AGwwYgxbs=;
        b=MYWjUoo2byrbSroZQVQE9ChLaw/YctkDjy+5ckiNOldwl7TJOUt7vLZcUvoYNjjBY2
         znQcFaDSNp17kDFWTRH9wCxJ5AhSdelm3EkX6gpJ5ufVp3ZmBjayfjUUZND+w8Ihjpwu
         gxUtQCbHTvdXBg0A2+oqjHJB+g8ayOik682r+RPXTYwRO0u+WBnWn+QqPcTspGQlkAO0
         I86I7HRVmIervrDDqB0uV/m83bJUoqoikqfGn9h7JzcCz7OKyx4T5Sf+eCdlS+39g1jg
         fQ7g9jIHPp6xcNxFlOYM+ycf40QgB7WvxYgc1Mi/X/XTnS48G1tEspXpMDPoK2pSXLPp
         yemw==
X-Forwarded-Encrypted: i=1; AL+hErGbt9lC25EidfFigrfuepvtZTj2KlylPOpKT2IIpXC76+d5dGK3el0N07ZmyxbBzof1qgzppI8eWd8irka5qQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uGajt5HK6S5zXP/KZUKTIlv1o6Lg3Oxt86FRZ6qz+nNYccDaUR2
	joU71EOWIc7GrF1ixonBGEQiOa5vpLb+kl6hIngTJonzuFAWwXdNBiLJrk3FRb+CttsBLQTotYB
	Q39V9axH3rita6PBWyzitCr7ZJ9w9VVM=
X-Gm-Gg: AZFdTZdA4IfIfbQ357Db7zABifR7bk3Z4A0t+uYIZXr8W8ptHvq+cxpQKkU4sKzmZu2
	JgxkxYzSco5ho5mwn+oapOnq9rxRaqU4G9UchyoImHTeO0QVaoqf8fHdTSBJ9+hV2R7fQwbZwEh
	7iX2jI6i/eOLds4Ld6mnrWJZ3URaaLA8AZ3mCX3bf9jbcDP+sg8cobzPnp0ObNGh5ocIxkBCHNN
	lDxrojb4e+bSDAgHxmqXnvxxgWJ/xihkUiLnmOJwyQCnVO+6TMv3GMX+mNKmBS52DTT+S0d1ZpK
	8fFIoa10QPbRJIr53Mb8cWcx9aSkzm0hhRU+bbEilcoYaxN2+0ZTCmbDewp3i6xVWh2RXZ8mnmT
	pXke5emP+xkFTLrh25mjJe8lg6elT5UYkLBl2beYCZrudgBWADtyx/o3majeJYZyk5aLa6ubXEH
	yxJA6WxegB30hs4QbBvShO+L6TXH3szAjRi9b7nA6rs418mhy9oInr6mkut2o2Ji+93GXqWBZUL
	w==
X-Received: by 2002:a05:7300:d709:b0:386:abe8:32b0 with SMTP id
 5a478bee46e88-38b2785a2f5mr36379756eec.8.1798574747739; Tue, 29 Dec 2026
 12:05:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Alan Almeida <alan241093@gmail.com>
Date: Wed, 30 Dec 2026 01:35:35 +0530
X-Gm-Features: Aa3M54qyXxNc61ZHmsgRJLFpvE0c2Gzjr399IvEEGYB87VLGnaVYSENcr-JJli0
Message-ID: <CACfKefARJi_bqVj8ThR=HmneiFy_cfNLDZGM7h6vbzSzSvCn-Q@mail.gmail.com>
Subject: MT7921AU (0e8d:7961) BT firmware ABT crash on every cold start over USB3
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>, marcel@holtmann.org, sean.wang@mediatek.com
Cc: linux-bluetooth@vger.kernel.org, linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_120549_517722_DE401AA8 
X-CRM114-Status: UNSURE (   7.13  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Reporting a reproducible issue on an ALFA AWUS036AXML (MediaTek MT7921AU,
USB 0e8d:7961, enumerating at SuperSpeed), btusb+btmtk, Linux 7.0.0.

On every cold enumeration the BT controller firmware crashes during
btmtk_usb_setup() and only recovers after btusb's usb_queue_reset_device():

  Bluetooth: hci1: HW/SW Version: 0x008a008a, Build Time: 20240219111427
  Bluetooth: hci1: command 0xfd98 tx timeout
  Bluetooth: hci1: Failed to apply iso setting (-110)
  Bluetooth: hci1: Device setup in 2204387 usecs
  Bluetooth: hci1: Opcode 0x0c03 failed: -110            # HCI_Reset
  Bluetooth: hci1: Failed to read MSFT supported features (-110)
  Bluetooth: hci1: AOSP get vendor capabilities (-110)
  usb 7-1: reset SuperSpeed USB device number 8 using xhci_hcd
  Bluetooth: hci1: Device setup in 2479672 usecs         # 2nd try works

The pending /sys/class/devcoredump dump shows it is a real firmware data
abort, not a slow command:

  ;<EXCEPTION> , BGF0, id=0x1 BT , ... ipc=0x921672, swid=0x7310,
                itype=0x731000E2
  ; exception type: ABT

Findings:
 - Firmware-independent: identical crash with BT_RAM_CODE_MT7961_1_2_hdr.bin
   build 20240219 and current upstream 20261207 (same PC region).
 - Independent of the 0xfd98 ISO command: 18/20 cold-start 0x0c03 -110
   failures in my logs had no iso line at all.
 - Deterministic software reproduction (no replug):
     D=/sys/bus/usb/devices/7-1
     sudo sh -c "echo 0 > $D/authorized; sleep 2; echo 1 > $D/authorized"
 - I tested adding btmtk_usb_subsys_reset() before the first firmware
   download on the 0x7961 path: the crash still occurs every time and setup
   time grows from ~2.7 s to ~13.6 s. That matches the reverted regression
   ccfc8948d7e4, so I am NOT proposing that; reporting for awareness.

After the automatic USB reset the controller works (LE scan + inquiry OK),
so this is cost (~8 s + a devcoredump) and error-level log noise on every
cold start rather than a dead device.

Full writeup, both kernel logs, the decoded coredump and the tested patch:
  https://github.com/iwtga/mt7921au-bt-cold-start
Downstream discussion: https://github.com/morrownr/USB-WiFi/issues/107

Is this a known mt7921au-over-USB3 limitation, and if so would a lower log
level / documented quirk for the auto-recovered cold-start case be welcome?

Thanks,
Alan Almeida

