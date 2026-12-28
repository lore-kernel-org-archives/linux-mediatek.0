Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CEB2606A31F
	for <linux-mediatek@archiver.kernel.org>; Mon, 28 Dec 2026 16:04:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EwPtcVap;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZL9V5xeh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:MIME-Version:Reply-To:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=lWHEyedcOXW+/CX8gha+ir4fiopBhTqZxT/B6fnbsFg=; b=EwPtcVapx8e34qbiYLjRYRWRbf
	kGXcIAkWL6ihd5/YYx4gz+TDWv3t0a5Nd/XDgOSwuEYQJhzwE8xa+vkvYG1UE3+/+suNk0be8aecV
	TtLzjd5zJW5p5CJbkp684qv0K8yNMv5degTUcY0UPdmUY+1RbCJlabGRRIDYeJk01I9azHZt4Oiwf
	IMkSHE6EVH7QoBeCmcgxiwNEAXaBrT/a5J+pShe+Jvru5xDcbN7ipGHw1V+TUOURsgqt9gaEH8uGO
	cT7/XB7qRx77PjqrejYapSPGSYTztS2yhs6arrxbiS4ZARdz68pOX+StiV8KNpWel7pRMoWkwv8mB
	3iV4qGOw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiDCn-00000002Xt1-1szf;
	Mon, 28 Dec 2026 16:04:13 +0000
Received: from mail-dl1-x1234.google.com ([2607:f8b0:4864:20::1234])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiDCk-00000002Xse-0Cmy
	for linux-mediatek@lists.infradead.org;
	Mon, 28 Dec 2026 16:04:11 +0000
Received: by mail-dl1-x1234.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso5081839c88.1
        for <linux-mediatek@lists.infradead.org>; Mon, 28 Dec 2026 08:04:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798473849; cv=none;
        d=google.com; s=arc-20260327;
        b=syia2VO29W8M9yX0dWxfkPeDn6kvRxkjKcSJTbfctYwE48h8CPEbSDsQDD8PqLIIGv
         G0nAioZGq9B54kDT7xfRIHPU9qBp2wZYbwHBH/dEXojNlL462LvljaizNJbZkL4YwYsw
         VHUvDANddbvPeAZ0hyNkIJceTR1FmaF6xYWpG2wpneYgqS1NvGh1dRxNgFgJ3UXVvkNA
         bNLqvVArbwrQRkStMnOkx7lB4LXC8zt4TpdCmZyjlsvL17hG4+CL3SYjXkycqMvKV7ah
         NTH/vloBZEOK8IqAByUoDZTp97EOIqf7wl1udwpPb/aWUvOtiG9g55c5Z1Ce0Z6lNYFH
         jc4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=lWHEyedcOXW+/CX8gha+ir4fiopBhTqZxT/B6fnbsFg=;
        fh=vS0bHHC4CCHp5XMKTks/J4h87305Wu5GUl4setsvvbI=;
        b=Buu2Q9TUTPkZ2ALshcpprw3qxbgDzJMRRgKo/qEI9KgONHxOwGnzehvjS3U8L2gS/F
         iCNxDbQFuZkEbvbicz56zMr13TzEtq0urkyNOzjkCCO/BvsE4GP/xviJKFOsJddugw4T
         emG2yIwvUQa62wfu3oAVW4JOVUE0jOLXnnFS2Rvf3uP5Cdbl7YSAu43XdHr1BN5yVATt
         YCzl/sJN0loabZTVtJtr3K2Qk+4sCMyZYXHXWOzqYa6qoA4HUYkGibplCyea0vApSope
         050ZN6CDgAJ6u85Sdz2SuhRnxYEUO9gea69zbfq6GtIpFTO6gCWCeBXdwTADdl0TEMl1
         u2qA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798473849; x=1799078649; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lWHEyedcOXW+/CX8gha+ir4fiopBhTqZxT/B6fnbsFg=;
        b=ZL9V5xehSBnJ9r64ITZExR9YCWB80jgrGHN6cblAmeftO6lk5kqRX/fSsz+ltQPlN9
         nWboxWX6OqCC7wcxhtIM37CENfkO5sPp53R64Ao1BvR4bzQpEdtWSAmYYD4iguzmSQN6
         WPZVwRkcpUT/4MjphSNblKvZ2YYqMR8wD3yvJmcwGhrfezd/tbcYK3VfQQu55/LSqkcM
         zgcdpituYQVkABsdHP4M8q+2aaVdbsd8admlJbRoB00k2iO+6ZI6axP9bqE5h0tySJ4e
         9iv7Wbep9dgzg3yK1h6PArmUWT1fgWbdeMgw+BH5L68JQvlM+kO14bPzaFQSWqOty18u
         pqGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798473849; x=1799078649;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lWHEyedcOXW+/CX8gha+ir4fiopBhTqZxT/B6fnbsFg=;
        b=cvxANE8uxjpn7wmEkwbBllfy5xmF9xvRxEpn7KhLaBggGl9cktLxXSjl22sa3XuB9A
         AMhxtJlxVd+XFDsRVoTlx23gc8YE7PNdv5m+rWsXX7DRBGJlEZxWSOVWFV077wtZN8B4
         qkoLdFXFWln1qvnAEMslPQVYBUwBAlDD4k6mdPUk0gq0PmrZVz8oIMuK0SlkRFh/rQeZ
         fCv3dbat4r4rsjitqXPZHaj5sJmzKxU53xZ/D2irUHQqKHRZ4rUrPsvBM0vCaIKH2guj
         QwdmlGT511nvojpoD/8vHcMC/PdFxeG9amzvW+kkw+DtIcw5L8YOkUcu30XYIUl4DlwS
         ttpw==
X-Forwarded-Encrypted: i=1; AL+hErEXkoCACqwKgSiSX2qOZ/d20T8wOtcD+QgTbnqPg1qjs189hSU119WhJrrV3Weest9aB2jBQLNXWsW941h+3w==@lists.infradead.org
X-Gm-Message-State: AB4q+uEZhLFbE9KSKrdJZwVx8Em1xIDBK3VPJ9b8jqyIesVrJS7rwOTn
	ak12RfyteMK56BECR5Vs0uamvXmOeZ+ADDG3hMnI7riOtE5Loj4bDwQ6NJO1oFY56QPz1R90znu
	pa9ewXf476+bMitg3fk9xfMG5eFdSZG8=
X-Gm-Gg: AZFdTZd6NL3PbISCfXJ+9B/w7tu/XQFFQme1ov9Bu9jC+/8mlr6Hk3TltHWo7wHXrXB
	tdlQPHnqwjOWF7DLzD6ncGwvC+hFK28JCQzOrAoOPchExlihHQYJC4Heh0qY6oMNakGpT5uNEHX
	HBlrQMXi4opFacfwwwxAQUD7oH32ZfqhxGjmt8btm40Zn4tGbBFSP1TbuqmOoWkbHxE6TG6Tikb
	X4Hdq2Tv212/vcuCi4PX7G0sGRU6sAI/GtpFO1lpIiL6RHaDA0z93r4T5iSErvrm4A3EHh+c0y1
	NZNVR0nGu/+w7XduAUJ0oKu8m3St4yy++9Mr0tMfxbqrqfx4Qgs3PNRCVjG/a740Z8P+Aoa/ILw
	I8Y4u+0ZoAviDl3CNXg/RGLd1AphP6OqMP8sF5tyvt7+Wsxskd2ClZSYc9MOJ1znBPLJmQhVyAt
	7Owz4FT/MZBNkXtvl2noyZVhDEh4CeVQ4wtQ==
X-Received: by 2002:a05:701a:6952:20b0:196:e2d0:129 with SMTP id
 a92af1059eb24-1c9b28bb8c2mr19055924c88.2.1798473848636; Mon, 28 Dec 2026
 08:04:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Dennis Soong <dso2ng@gmail.com>
Date: Tue, 29 Dec 2026 00:03:56 +0800
X-Gm-Features: Aa3M54qMoHyk-DhQNxj01B8KDDrkxftSHfzqHG13RyFiRFnssTFOjgc0C4lwWJs
Message-ID: <CAEu19-TQCOLcb_=4WgADC3PGcUdg1G=KaS9LJxJb=z0_Ms7_xw@mail.gmail.com>
Subject: [REGRESSION] MT7925 Bluetooth WMT timeout on Framework Laptop 13 Pro
 with firmware 20261126113256
To: felipebustillo@outlook.com
Cc: linux-bluetooth@vger.kernel.org, linux-firmware@kernel.org, 
	linux-mediatek@lists.infradead.org, chris.lu@mediatek.com, 
	sean.wang@mediatek.com, Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_080410_153028_9E3721E9 
X-CRM114-Status: UNSURE (   7.88  )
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Felipe and all,

I'm following up on this report:
https://lore.kernel.org/r/DU5PR02MB10474BABE37E0F77974BEAB42D924A@DU5PR02MB10474.eurprd02.prod.outlook.com

I saw the same WMT timeout on a Framework Laptop 13 Pro with a different
MT7925 USB ID. After two warm reboots the controller was still missing.
It came back after I switched only the Bluetooth firmware to the older
build and shut the laptop down fully before powering it on again.

  Framework Laptop 13 Pro (AMD Ryzen AI 300), BIOS 04.02
  MediaTek MT7925 (RZ717), USB 0e8d:0717, PCI 14c3:0717
  CachyOS, 7.4.0-6-cachyos throughout, BlueZ 5.88-1.1

The first failing boot showed:

  Bluetooth: hci0: BT HW ver: 0x7925, SW ver: 0x0000, Build Time: 20261126113256
  Bluetooth: hci0: Execution of wmt command timed out
  Bluetooth: hci0: Failed to send wmt func ctrl (-110)
  Bluetooth: hci0: Failed to read uhw reg(-110)

Cycling the USB port and unbinding/rebinding the xHCI controller did
not recover the device. On subsequent warm boots, USB enumeration
failed before btusb could load the firmware:

  usb 3-5: device descriptor read/64, error -110
  usb 3-5: device not accepting address 5, error -62
  usb usb3-port5: unable to enumerate USB device

I verified that the decompressed Bluetooth firmware is identical in
linux-firmware-mediatek 1:20261224-2 and 1:20261224-3. I left -3
installed and put only BT_RAM_CODE_MT7925_1_1_hdr.bin from
1:20261124-1 under /lib/firmware/updates/7.4.0-6-cachyos/mediatek/mt7925/.
The Wi-Fi firmware was unchanged for this test.

After the full shutdown and power-on, the kernel reported:

  Bluetooth: hci0: BT HW ver: 0x7925, SW ver: 0x0000, Build Time: 20261016233221
  Bluetooth: hci0: Device setup in 1660005 usecs

bluetoothctl showed Powered: yes. I haven't tested a full shutdown
with the newer build still in place, so I can't separate the effect
of the power cycle from that of the firmware change on this machine.

Thanks!
Dennis Soong

