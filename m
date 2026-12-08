Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4AF3606A32D
	for <linux-mediatek@archiver.kernel.org>; Tue,  8 Dec 2026 17:00:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NOLEloxI;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jc9xV/3D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Date:Message-Id:From:Subject:Content-Transfer-Encoding:MIME-Version:
	Content-Type:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/hF9tWe00Dx+6m1fWySy41i7+/4xZ44MkOjxugo5b1c=; b=NOLEloxIB8kasO
	JuxrboksGU3NKidSQnseQxplU9gaPgqMtOxE3eT514fFRU0A7BcMM2aKK54Vf2/hX4Xljh1ElmpEr
	ciejFYpGCL/93yya6DxN+h5UpuzFXIPDX6ADttkh/4osoqft2xil6dldYfzpYBfEzLgIiTpjZXPlN
	FnpzyRRjsEfHTjUKTYv5lD4ZjSbm0eZEwK5WsuFqy3ISQLv67GxHygaEdDd/TiUCLVjTMI3+hLRXx
	VchcQiPr/GDbiiNwT5sAPgoACeiGe6oxvGci0gr41LEPtCgVmYEyiM2pVuHJcvJZcM/2AQrRwUYPv
	f4itdhpNryLuHSOYBozA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayYG-00000009kde-3xZC;
	Tue, 08 Dec 2026 17:00:28 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayXy-00000009kM2-3iim;
	Tue, 08 Dec 2026 17:00:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4A3274023D;
	Tue,  8 Dec 2026 17:00:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2789F1F0092B;
	Tue,  8 Dec 2026 17:00:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749210;
	bh=/hF9tWe00Dx+6m1fWySy41i7+/4xZ44MkOjxugo5b1c=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Jc9xV/3D05bdiqPCars20c2+xroAj+Qxlkl52AGULTJsj3m1dw0MrQeoexpIsQA2L
	 zZ1r/ZA6iYGyKuZD0XoBGW46u+Lqq6j8F7oaaflNxxE7DVexCRoMybRu5ryaf9fghZ
	 Fk/CX7bB8GlTPitCJ506IU8k4ArKqmmvvIRcWQd1HWvyptBhKrg8SmHRHQAwfcoX9w
	 laFW1yAi84Sx198l6Mu5hfqbDheo0DF9/ivvvoyeELejtGwpYclryMUVJxz48q1MNB
	 8bqiTuZxMpJ4ax1aVhGU3YeKuEr76zynvPBJoZvfvgr4/eKmJCI0xBO2yW31Z7i6Lc
	 aIfqvMWmsjmKw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CA713808236;
	Tue,  8 Dec 2026 17:00:10 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH 00/10] Bluetooth: Fix 10 critical and high bugs across
 6lowpan
 and HCI drivers
From: patchwork-bot+bluetooth@kernel.org
Message-Id: <179674920864.1324336.17625329788436070135.git-patchwork-notify@kernel.org>
Date: Tue, 08 Dec 2026 17:00:08 +0000
References: <20261207154915.2417-1-lee@kernel.org>
In-Reply-To: <20261207154915.2417-1-lee@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, pzalewski@thegoodpenguin.co.uk,
 abhishekpandit@chromium.org, alex.aring@gmail.com, brgl@kernel.org,
 chandrashekar.devegowda@intel.com, chris.lu@mediatek.com,
 glennrubenbakke@nordicsemi.no, johannes.goede@oss.qualcomm.com,
 tedd.an@intel.com, johan.hedberg@intel.com, jukka.rissanen@linux.intel.com,
 kiran.k@intel.com, linux-arm-msm@vger.kernel.org,
 linux-bluetooth@vger.kernel.org, luiz.dentz@gmail.com, marcel@holtmann.org,
 ohad@bencohen.org, sean.wang@mediatek.com, gubbaven@codeaurora.org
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This series was applied to bluetooth/bluetooth-next.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Mon,  7 Dec 2026 15:48:21 +0000 you wrote:
> These issues were reported by Sashiko.
> 
> This series addresses ten critical and high issues across Bluetooth
> 6LoWPAN, btintel_pcie, btmtkuart, hci_bcm, and hci_qca, grouped by
> driver.  The fixes cover skb header linearity checks, 6LoWPAN module
> reference and device teardown serialisation, Intel PCIe ring index and
> NULL hdev validation, MediaTek skb use-after-free, Broadcom device
> lookup safety, and Qualcomm memdump work cancellation.
> 
> [...]

Here is the summary with links:
  - [01/10] Bluetooth: 6lowpan: Ensure dispatch byte is linear in recv_pkt()
    https://git.kernel.org/bluetooth/bluetooth-next/c/8f4202b321b0
  - [02/10] Bluetooth: 6lowpan: Validate IPv6 header length in setup_header()
    https://git.kernel.org/bluetooth/bluetooth-next/c/6e4c660e797f
  - [03/10] Bluetooth: 6lowpan: Acquire module reference before setup_netdev()
    (no matching commit)
  - [04/10] Bluetooth: 6lowpan: Serialise device teardown with peer insertion
    (no matching commit)
  - [05/10] Bluetooth: 6lowpan: Unlink devices without allocation in disconnect_devices()
    (no matching commit)
  - [06/10] Bluetooth: btintel_pcie: Validate cr_tia in TX and RX MSI-X handlers
    https://git.kernel.org/bluetooth/bluetooth-next/c/f74e13288321
  - [07/10] Bluetooth: btintel_pcie: Guard against NULL hdev in GP0 handler
    https://git.kernel.org/bluetooth/bluetooth-next/c/82cff482ab11
  - [08/10] Bluetooth: btmtkuart: Cache event code before hci_recv_frame()
    https://git.kernel.org/bluetooth/bluetooth-next/c/418b134d3f6f
  - [09/10] Bluetooth: hci_bcm: Avoid dereferencing freed device in bcm_device_exists()
    https://git.kernel.org/bluetooth/bluetooth-next/c/b0e9b26838bf
  - [10/10] Bluetooth: hci_qca: Cancel memdump work items in qca_close()
    https://git.kernel.org/bluetooth/bluetooth-next/c/560aa6a0ab9d

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



