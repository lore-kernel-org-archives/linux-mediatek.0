Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65632606A33B
	for <linux-mediatek@archiver.kernel.org>; Tue,  8 Dec 2026 08:00:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x4egUqGA;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=elLg5RtX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mXanOJ4nHVb170tP1A6nyU1AGLZfbBvwcOKUREq/kk0=; b=x4egUqGAd0UWFUHg+B3lqggg1T
	cUxiDJs25p3DZl8u1Lu+A84phInpeW86wmRt7FoKaxm9WDUpBdTMSeJv73qHN/kBvCsor3Iq6YRhC
	YdnMNf10ynohrmfhnB9Q432sh1MEkksbAHhjDgOhv0j8vzNjatY2j9xXNsl9ms9MMVCnB+1/ITRJk
	27IjzTyayToEhdSXkCh3eqkTV/Sq2gpDny75xW/vIv5HEkfE0DH+r21ltHUBnK+hfaqX+9LUbGycJ
	jDYUDJ0S1tzNSUCCGesxw2AulgfYt3zU/2XNvpz3LXBtF30DBZ8UjZspvwJfirX3xJ5sYPUwL/HT4
	ch4OE31A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaq7J-00000008Rd7-0Z6H;
	Tue, 08 Dec 2026 08:00:05 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaq7I-00000008RcY-0gNc;
	Tue, 08 Dec 2026 08:00:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 06AA861537;
	Tue,  8 Dec 2026 08:00:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 354591F0092B;
	Tue,  8 Dec 2026 07:59:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796716802;
	bh=mXanOJ4nHVb170tP1A6nyU1AGLZfbBvwcOKUREq/kk0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=elLg5RtXTKYP1hSjQaiJLMcME686xEzeIAsH60oopPQQpSyWBa1YMlYVq17ZuawaZ
	 RNvIg58DQg8PldvLsj4YkqG0Un+OH+1taAlqJSQICTwNsJmIEeZLt7AOA8qAjO8yEp
	 FlK77ytCyNYn9ybyHtjliOD//ABIrbD8HVqzC47KxSQ4nq9tMeCS1Ghhr+AYuaH3If
	 NnWjLp7yeKsT9GqblLg5T8uiPt2dSo2V+5qUncAZC1wQawOvnfvbHpmuTZqZs+FCeN
	 eTlx42ccYBODVSY8KXNokpYDlVaS3ksu2cIKpJSU95eOOM5Ng8bv9HpG0amXL6A4MQ
	 0RkgN8Ach3d+Q==
Date: Tue, 8 Dec 2026 07:59:55 +0000
From: Lee Jones <lee@kernel.org>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	"Pawel Zalewski (The Capable Hub)" <pzalewski@thegoodpenguin.co.uk>,
	Abhishek Pandit-Subedi <abhishekpandit@chromium.org>,
	Alexander Aring <alex.aring@gmail.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>,
	Chris Lu <chris.lu@mediatek.com>,
	Glenn Ruben Bakke <glennrubenbakke@nordicsemi.no>,
	Hans de Goede <johannes.goede@oss.qualcomm.com>,
	Ho-Jeong An <tedd.an@intel.com>,
	Johan Hedberg <johan.hedberg@intel.com>,
	Jukka Rissanen <jukka.rissanen@linux.intel.com>,
	Kiran K <kiran.k@intel.com>, linux-arm-msm@vger.kernel.org,
	linux-bluetooth@vger.kernel.org,
	Marcel Holtmann <marcel@holtmann.org>,
	Ohad Ben-Cohen <ohad@bencohen.org>,
	Sean Wang <sean.wang@mediatek.com>,
	Venkata Lakshmi Narayana Gubba <gubbaven@codeaurora.org>
Subject: Re: [PATCH 00/10] Bluetooth: Fix 10 critical and high bugs across
 6lowpan and HCI drivers
Message-ID: <20261208075955.GG12361@kernel.org>
References: <20261207154915.2417-1-lee@kernel.org>
 <CABBYNZ+oU7_pDC5d+U67jmZTk3KHp0Rmc=+Mo6dxX62hAZsn5Q@mail.gmail.com>
 <CABBYNZLwvtPf=7wWiUq0Uf6NoRHejduumMcQ+bjrtQAOSu-mwg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CABBYNZLwvtPf=7wWiUq0Uf6NoRHejduumMcQ+bjrtQAOSu-mwg@mail.gmail.com>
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 07 Dec 2026, Luiz Augusto von Dentz wrote:

> Hi Lee,
> 
> On Mon, Dec 7, 2026 at 3:24 PM Luiz Augusto von Dentz
> <luiz.dentz@gmail.com> wrote:
> >
> > Hi Lee.
> >
> > On Mon, Dec 7, 2026 at 10:49 AM Lee Jones <lee@kernel.org> wrote:
> > >
> > > These issues were reported by Sashiko.
> > >
> > > This series addresses ten critical and high issues across Bluetooth
> > > 6LoWPAN, btintel_pcie, btmtkuart, hci_bcm, and hci_qca, grouped by
> > > driver.  The fixes cover skb header linearity checks, 6LoWPAN module
> > > reference and device teardown serialisation, Intel PCIe ring index and
> > > NULL hdev validation, MediaTek skb use-after-free, Broadcom device
> > > lookup safety, and Qualcomm memdump work cancellation.
> > >
> > > Cc: "Pawel Zalewski (The Capable Hub)" <pzalewski@thegoodpenguin.co.uk>
> > > Cc: Abhishek Pandit-Subedi <abhishekpandit@chromium.org>
> > > Cc: Alexander Aring <alex.aring@gmail.com>
> > > Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
> > > Cc: Bartosz Golaszewski <brgl@kernel.org>
> > > Cc: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>
> > > Cc: Chris Lu <chris.lu@mediatek.com>
> > > Cc: Glenn Ruben Bakke <glennrubenbakke@nordicsemi.no>
> > > Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>
> > > Cc: Ho-Jeong An <tedd.an@intel.com>
> > > Cc: Johan Hedberg <johan.hedberg@intel.com>
> > > Cc: Jukka Rissanen <jukka.rissanen@linux.intel.com>
> > > Cc: Kiran K <kiran.k@intel.com>
> > > Cc: linux-arm-kernel@lists.infradead.org
> > > Cc: linux-arm-msm@vger.kernel.org
> > > Cc: linux-bluetooth@vger.kernel.org
> > > Cc: linux-mediatek@lists.infradead.org
> > > Cc: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
> > > Cc: Marcel Holtmann <marcel@holtmann.org>
> > > Cc: Matthias Brugger <matthias.bgg@gmail.com>
> > > Cc: Ohad Ben-Cohen <ohad@bencohen.org>
> > > Cc: Sean Wang <sean.wang@mediatek.com>
> > > Cc: Venkata Lakshmi Narayana Gubba <gubbaven@codeaurora.org>
> > >
> > > Lee Jones (10):
> > >   Bluetooth: 6lowpan: Ensure dispatch byte is linear in recv_pkt()
> > >   Bluetooth: 6lowpan: Validate IPv6 header length in setup_header()
> > >   Bluetooth: 6lowpan: Acquire module reference before setup_netdev()
> > >   Bluetooth: 6lowpan: Serialise device teardown with peer insertion
> > >   Bluetooth: 6lowpan: Unlink devices without allocation in
> > >     disconnect_devices()
> > >   Bluetooth: btintel_pcie: Validate cr_tia in TX and RX MSI-X handlers
> > >   Bluetooth: btintel_pcie: Guard against NULL hdev in GP0 handler
> > >   Bluetooth: btmtkuart: Cache event code before hci_recv_frame()
> > >   Bluetooth: hci_bcm: Avoid dereferencing freed device in
> > >     bcm_device_exists()
> > >   Bluetooth: hci_qca: Cancel memdump work items in qca_close()
> > >
> > >  drivers/bluetooth/btintel_pcie.c |  39 ++++++---
> > >  drivers/bluetooth/btmtkuart.c    |   3 +-
> > >  drivers/bluetooth/hci_bcm.c      |  22 +++--
> > >  drivers/bluetooth/hci_qca.c      |   2 +
> > >  net/bluetooth/6lowpan.c          | 140 +++++++++++++++++--------------
> > >  5 files changed, 120 insertions(+), 86 deletions(-)
> > >
> > > --
> > > 2.56.1.915.g69d5ec7298-goog
> >
> > Sashiko flagged 2 problem with this set:
> 
> https://sashiko.dev/#/patchset/20261207154915.2417-1-lee%40kernel.org

Thanks for the heads-up.  I'll look into those very soon and get v2 out.

-- 
Lee Jones

