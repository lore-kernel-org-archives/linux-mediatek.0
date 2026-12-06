Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A404A606A321
	for <linux-mediatek@archiver.kernel.org>; Sun,  6 Dec 2026 11:16:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Wqse2GQA;
	dkim=pass (2048-bit key) header.d=omnilinx.com header.i=@omnilinx.com header.a=rsa-sha256 header.s=dkim header.b=QB/L7ucf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:Cc:To:From:MIME-Version:Date:Message-ID:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=uhMnD5Yjw1IFRWG+gW9p9ORNPFH6rp6lPTz14ja0E58=; b=Wqse2GQAe4LC5sLJunxKGJdATm
	9B5Mw5z1nkRQq38SfPMJjPZyBE8BDpsxjbADM84LHmnKHxsDnApeMOSdERTjsaS/liWBoc5cc5HNt
	D248OR5VKDRZxrAe7iWgz497fFQzRZo2BlbbJNw+gy3Lmeu1Ho9lZ29DPYm74/XGvbdE7r0XxDQNT
	FhuOAktIn5WGeOYlH+vQ9tks7x1EfX0q6m3xCaMqjwmv8zTTcfgOEZO6FGNdRktbKH5J/ljY4+z9a
	PmW95b0dO3+9QOQNB6QNFVUNICA7RuuRH8wcNH1LCkInSibONRQNYAw7qIZlZhLR7OcEPv9bV3v44
	uHAnt/9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaAEZ-00000003VNb-2kaS;
	Sun, 06 Dec 2026 11:16:47 +0000
Received: from mail.omnilinx.com ([94.155.49.184])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaAEW-00000003VNB-0hwe
	for linux-mediatek@lists.infradead.org;
	Sun, 06 Dec 2026 11:16:45 +0000
Message-ID: <2f27a3df-d4c0-4f8e-ab88-9e180ed3f01e@omnilinx.com>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=omnilinx.com;
	s=dkim; t=1796555797;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=uhMnD5Yjw1IFRWG+gW9p9ORNPFH6rp6lPTz14ja0E58=;
	b=QB/L7ucfjd8erFcFHf8S0UgTdbG52k3PIFb0QvPSuss/4JeKFqG4IY9SbQw+OIQbsERGoS
	Sim/ncxXgpjec8skiBJY/rofdrowKvD170NuiVlLhkppHk3rOYlwy2nrLCMt4UtfoVZMmt
	j076Ew+EgutF12cTOvQQpdTf7mUV6D0IpVFqot2tkDhda12xDMGpws3SW+4tNPh112owkB
	S3m1iQY9KgHKKErOVAzUBUdpoU+DD+PTsXSAPGs6rBMEvSE3iMfwuf5nVr8fTP5I6wBMz6
	kd17a8EXlP4ZhmxCGG7tNKR0JNG+TzMjxXtWTlibu6bhK1XkxVwd2KjLqGPF0g==
Date: Sun, 6 Dec 2026 13:16:36 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Language: en-US
From: Presiyan Kostov <pkostov@omnilinx.com>
To: linux-bluetooth@vger.kernel.org
Cc: linux-mediatek@lists.infradead.org, linux-firmware@kernel.org,
 regressions@lists.linux.dev
Subject: [REGRESSION] Bluetooth: btmtk: MT7921 (13d3:3563) drops off USB and
 cannot re-enumerate (-71) with BT fw 20260224111243
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_031644_540929_B3AA3000 
X-CRM114-Status: UNSURE (   8.73  )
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
X-Spam-Status: No, score=-6.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Since the MT7921 Bluetooth firmware was updated to build
20260224111243 (mediatek/BT_RAM_CODE_MT7961_1_2_hdr.bin, shipped in
Ubuntu linux-firmware 20260319.git217ca6e4), the Bluetooth USB function
on my laptop regularly disconnects from the bus and never comes back.
hci0 disappears until the machine is rebooted. Wi-Fi on the same chip
(mt7921e) keeps working.

With the previous firmware (build 20240219111427) on the same kernel,
the device occasionally disconnected but always re-enumerated within
about a second.

Hardware: ASUS TUF F15 FX506HC, MediaTek MT7921
   Bluetooth: USB 13d3:3563 (btusb/btmtk), usb 3-14
   Wi-Fi:     PCIe 14c3:7961 (mt7921e)
Kernel:    Ubuntu 7.0.0-44-generic (also seen on 7.0.0-38)
BlueZ:     5.85
Cmdline:   quiet splash pcie_aspm=off rfkill.default_state=1
            asus_wmi.fnlock_default=0

It happens both with and without Bluetooth traffic. Two recent
examples:

1) 2026-12-05, A2DP headset streaming, no SCO errors in this boot.
    A single disconnect, then the port cannot be enabled:

   08:38:26.599 usb 3-14: USB disconnect, device number 5
   08:38:27.700 usb usb3-port14: Cannot enable. Maybe the USB cable is bad?
   08:38:28.652 usb usb3-port14: attempt power cycle
   08:38:29.604 usb usb3-port14: Cannot enable. Maybe the USB cable is bad?
   08:38:30.399 usb 3-14: new full-speed USB device number 11 using xhci_hcd
   08:38:30.399 usb 3-14: Device not responding to setup address.
   08:38:30.812 usb 3-14: device not accepting address 11, error -71
   08:38:30.812 usb 3-14: WARN: invalid context state for evaluate 
context command.
   08:38:30.812 usb usb3-port14: unable to enumerate USB device

2) 2026-12-06, no Bluetooth device connected at all, 26 minutes after
    boot. A disconnect at 06:11:35 recovered within 0.5 s. At 06:28 the
    device went through several connect/disconnect cycles before it was
    lost:

   06:28:25.852 usb 3-14: USB disconnect, device number 8
   06:28:26.578 usb 3-14: new high-speed USB device number 9 using xhci_hcd
   06:28:26.709 Bluetooth: hci0: HW/SW Version: 0x008a008a, Build Time: 
20260224111243
   06:28:26.724 usb 3-14: USB disconnect, device number 9
   06:28:26.831 Bluetooth: hci0: Failed to write uhw reg(-19)
   06:28:27.947 usb 3-14: new high-speed USB device number 10 using xhci_hcd
   06:28:28.206 Bluetooth: hci0: Device setup in 126685 usecs
   06:28:28.446 usb 3-14: USB disconnect, device number 10
   06:28:29.535 usb usb3-port14: Cannot enable. Maybe the USB cable is bad?
   06:28:30.330 usb 3-14: new full-speed USB device number 12 using xhci_hcd
   06:28:30.442 usb usb3-port14: attempt power cycle
   06:28:30.820 usb 3-14: new high-speed USB device number 13 using xhci_hcd
   06:28:30.965 Bluetooth: hci0: Device setup in 126536 usecs
   06:28:31.695 usb 3-14: USB disconnect, device number 13
   06:28:32.783 usb usb3-port14: Cannot enable. Maybe the USB cable is bad?
   06:28:33.735 usb usb3-port14: attempt power cycle
   06:28:35.703 usb usb3-port14: Cannot enable. Maybe the USB cable is bad?
   06:28:35.703 usb usb3-port14: unable to enumerate USB device

In both cases the firmware loads and setup completes, but the device
drops off the bus again. Each time it comes back it falls to
full-speed, until the port cannot be enabled at all.

Per-boot history from the journal (same machine):

   Period          Kernel     BT fw build     Boots  Disconnects 
Unrecoverable
   23 Sep - 1 Oct  7.0.0-34   20240219111427  14     1            0
   1 Oct - 4 Oct   7.0.0-38   20240219111427  6      5            0
   4 Oct - 11 Oct  7.0.0-38   20260224111243  11     29           5

With 7.0.0-44 there were further unrecoverable losses on 3, 5 and 6
Dec. The kernel was the same before and after the firmware switch on
4 Oct, so I suspect the firmware, possibly combined with how btmtk/xhci
handle the reset.

I can test patches, an older/newer firmware blob or a mainline kernel.
Full logs are available on request.

Downstream report: https://bugs.launchpad.net/bugs/2170483

Thanks,
Presiyan Kostov

