Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A77C606A31F
	for <linux-mediatek@archiver.kernel.org>; Fri, 25 Dec 2026 07:39:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RJQ8ttET;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tSOQYPM5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Z/f5vwa5oTbfqLPKFkt6aqNsbUSKHGiE4loQmE+7xLU=; b=RJQ8ttETTbsPBVCNIR/ocBAyeF
	zYn+Vk/hSnEr97gSKLqfTbgwE5hulOTHh9CBur+fLnaJq3/ZOpAGgi8/6jDLg3Ey3V1g3283Oy6LW
	iP5JZMo96Ia7hBw4vfPrRm71mXVfYs0ou/G9+dP1sF1CIF87wQ+DhjQOuoO7JmnaKXfS5LIIhtaNh
	FO16cgwKlqsORXVkM+Aaripu6ccLan1DH7xTyBnPNY3YVVEg8tFANXRdA9LSa+rrkufFds+OL0LRM
	VoyZzyXKHoF5fnkbtjXnJ4vLi6V3iEmzbaRY3Q1ubAXlGVO/y0SGnVRXerdmiONshEEnDV/RjhrXa
	crFW4Nfw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgztr-0000000G6E5-0ygz;
	Fri, 25 Dec 2026 07:39:39 +0000
Received: from mail-dy2-x0a.google.com ([2607:f8b0:4864:36::a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgztn-0000000G6D9-1Uqf
	for linux-mediatek@lists.infradead.org;
	Fri, 25 Dec 2026 07:39:37 +0000
Received: by mail-dy2-x0a.google.com with SMTP id 5a478bee46e88-38753d0732aso1297968eec.1
        for <linux-mediatek@lists.infradead.org>; Thu, 24 Dec 2026 23:39:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798184373; cv=none;
        d=google.com; s=arc-20260327;
        b=TO/dWygHVBRbQwpAL8EYbXZjq5dMAO4nwNRq4KFcorepNZ8d5O3rRMwi2dbZR/ZVPs
         DE3fL4gquDxciWaIGmOBWRGyolQ7G8gmX1Fsx3Ue9kkFf5mKtUOFRN9ia+jGJdo/Agc6
         16+AB0Os7VG+OphtS9ZVxRyO23dZVodjoPJd12ub3JYOOZ+bA3i+Fk8wbbtByAymzCy3
         tCc9qzp011OQtgXlJ1bUxYGLWWI8qe6p+QuLigDL7a84nRbWOAMZBSj3BD2q9x7Xj8jn
         Bkjo1STGdcGqWE0zMLeT5h1e5VPEG4pl1ShjayXxUGBVsOPVWuQ2oOZFtf80GsJmCmAh
         Mw4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Z/f5vwa5oTbfqLPKFkt6aqNsbUSKHGiE4loQmE+7xLU=;
        fh=VT9WTZlyvZzmEBrnD+PU1K1MPC1LH8QT6/jdDICbaYI=;
        b=sY9QN6fyAY3P19Z9xgYH7OQKq88eGU2hRmrtZaKvp7EZDWOHyEMs08/C0KwXmtrQ9C
         0O0mZBjTRQCESYASLFWP5P4V9OyTq4mDY41Mg3rjTrXDTnZ4BfdmcHbsSR2IzcHfYyVC
         Kt0kRUDXWtLL6euwYHmsfMACXYdqMhPWpZs3/IghPPwTC5L17hB6M6j4lt/pmfazSkS7
         iePKAqeSKcCUYxbpNkq4QJZPfi2bZTz5X+usKfF4PRe8hmww6xbMr2I+mitm6QSNFHvZ
         p6QtWUWTIZUwHjHOAQPDoVquMvsinfiaPCEMUpnDJBWE36/SUD/4KKV3+DVN13R4mjyn
         FVAw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798184373; x=1798789173; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z/f5vwa5oTbfqLPKFkt6aqNsbUSKHGiE4loQmE+7xLU=;
        b=tSOQYPM5TAAQxQACvXGx5F/mG3yYNiJEM+ymV85jf1120BdHRsUMAGLYjngz9F1i22
         6kUGEw26lrO5fjLHAayiereHQdtwTmcLBz+jNS9NFYblGudmXjcj2lRhLWcJz5Vz1Bsk
         qrFu487DlG9ClkvGd2UR2V7+HQ5t+oSIJe4tsoMsLneRspmhf8Dem7mCA7kftT2Eet67
         Fm+VUeZnKyp8vjqTHi1Cevr8aMyBPvbwFw4xKM3IzTfC5vEBJHfb02GSDRq6SYwtQxqz
         5ITap6jkR1aoJ8XgucWr2GyMvnY/hNgK59N7E8OfOniyOJtjraounz6v04PCRAbtSlM6
         MhrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798184373; x=1798789173;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Z/f5vwa5oTbfqLPKFkt6aqNsbUSKHGiE4loQmE+7xLU=;
        b=KerX4+vYNbzBvMp0EnrGYeFiyM4u1BxK/XugGFiq6DvUL5Vng0ko2IyinBrtfaIUPm
         V7vxQjH6isXjxY7lVkdSFUoAnKS2LUJtemsBjSTTYOguzMZr52/XofAsb6rJKVVM2uSn
         HyrGuSKAIfRsAswyn3qaG4fdosPsKHGk2OQ+V4KkRL7u/HdtYEB9J6M/JI+9HY6NL/Xn
         QOtv+2MWyRR+UMFjohZAruOaLlrz3mVvddSCQHJUffiERsbxbrdeNyCubggecofxxPdw
         ww6vGzzoSb9wij8Au+N91E3POvPoo3V1QqGSWkluobMhK2LS8nhb8+KwwePOr+/BLFUv
         pQ0g==
X-Forwarded-Encrypted: i=1; AL+hErFm20s3Lq7Tsqbc0sYwYN+oxZRUZG5MSUmXgoU9P57fMInjMDJAdiAqk8BOY8QEbkMFsVUPd9AZvXL2ap+kEQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uF9aHM+evVgazjp/BypJTSybwIv0g6vWErFnaPg5MUrzdexLaIb
	0vpsTHoxwaAGCTYIzOWck+IkUPk2PFX39ymQ4QNre57EcZWfJUqWTvMtPHwBF2yvouy5gh6OQ9S
	R7r4GcuUHo1oGP1KiYFkfFYYERprD22eAOqZc4O4=
X-Gm-Gg: AZFdTZdoDUXBJXd5sFWl/IZNTtLH87S0b3feUDbhMmqwOFV/XFAcmGi/I5/BULyzL4N
	t0mM9qz+uOzZ86YTSA23JnJJqi2mYS9BfHFqtGe8RAX15F4Uj/0OnTUh1DumtuQhmFQjrKNw+41
	4iOnrnOWCy8HLusQSNGZ2C3c+oFS/DsUmqckNo16PuDcKz42xFiiLzvY7Seil/VlJbSzt/mZ3uZ
	dkOIo/AHWQyxYcliWUeJD0TpHRwMXUcDTy5RdPh7Yk/aDqk0zfF1F2jdfBBDX1tLPowwmziPcW+
	mfbB4m3IQdn53b2OzkAyktfNiiyqGWd9q7kIbzgilpWCr3SbWm0T59RxZaZ3VLwTnqNwjek1AvO
	CAJkfdm9w4lIuWayz6coFrYvlug9A77FQUz0CrzO93yvR1nXxHOt61FJHcpZqRAf6StPkjz92HS
	/PrOW7MxYdJCmahOkTy6ECQvOPh4UZcrfzPCaowlhCaTIKLA==
X-Received: by 2002:a05:7022:29c:20b0:1b2:366a:e7d1 with SMTP id
 a92af1059eb24-1c9b837494bmr10390377c88.32.1798184372557; Thu, 24 Dec 2026
 23:39:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261225023530.75263-1-cnfourt@gmail.com>
In-Reply-To: <20261225023530.75263-1-cnfourt@gmail.com>
From: Mark Anthony Agarro <markanthonyagarro@gmail.com>
Date: Fri, 25 Dec 2026 02:39:20 -0500
X-Gm-Features: Aa3M54qeEsxyTp9ai9d5qGRywpQcIMKjv8br2s0bh0OsoGcDzQrzVDndZ_F-8Ik
Message-ID: <CAD-8RTCb2hCYLNaPGnAedwuFqfE2YFjHEwpEKvVkAaxTXxZBCA@mail.gmail.com>
Subject: Re: [PATCH] wifi: mt76: mt7921: fix use-after-free in CSA worker
To: linux-wireless@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_233935_414047_F753DC23 
X-CRM114-Status: GOOD (  28.39  )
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I exercised this on MT7921-family hardware (MT7922 / mt7921e) via the
morrownr/mt76 out-of-tree build (same driver code), kernel 7.4.0-rc4.

With the patch applied I triggered an in-place channel switch from the AP.
The station followed it with no deauth and the same BSSID (i.e. a real
channel switch, not a reconnect):

before:
# iw dev wlp7s0 info | grep channel
channel 85 (6375 MHz), width: 160 MHz, center1: 6345 MHz
# iw dev wlp7s0 link
Connected to aa:f8:ff:96:5d:e1 (on wlp7s0)
SSID: UniFi_UCG_UX7
freq: 6375.0
signal: -34 dBm
tx bitrate: 2401.9 MBit/s 160MHz HE-MCS 11 HE-NSS 2

after:
# iw dev wlp7s0 info | grep channel
channel 169 (6795 MHz), width: 160 MHz, center1: 6825 MHz
# iw dev wlp7s0 link
Connected to aa:f8:ff:96:5d:e1 (on wlp7s0)
SSID: UniFi_UCG_UX7
freq: 6795.0
signal: -40 dBm
tx bitrate: 2401.9 MBit/s 160MHz HE-MCS 11 HE-NSS 2

dmesg was cleared before the switch; across the switch the driver logged
nothing and there was no splat:

# dmesg -C ; <AP channel change> ; dmesg | \
grep -ciE 'WARNING|KASAN|BUG:|call trace|use-after|refcount'
0

AP side (hostapd on the station's VAP) issued the switch:

wifi2ap13: IEEE 802.11 driver had channel switch:
iface->freq=6375, freq=6795, ht=1, ... cf1=6745
wifi2ap13: CTRL-EVENT-CHANNEL-SWITCH freq=6795 ht_enabled=1
ch_offset=1 ch_width=320 MHz cf1=6745 cf2=0 is_dfs0=0 dfs=0

and its station table kept the same entry (association time continuous,
not reset), confirming the client rode the switch rather than
reassociating:

# wlanconfig wifi2ap13 list sta
ADDR AID CHAN ... ASSOCTIME ...
ac:f2:3c:7e:09:bd 1 169 ... 00:06:28 ...

So the added mt7921_add_chanctx()/mt7921_remove_chanctx() mutex did not
deadlock on the connect or channel-switch paths, and mt7921_csa_work()
completed cleanly.

Caveat: this is a single switch on a non-KASAN kernel, so I did not force
the concurrent-teardown window the patch addresses -- it confirms the CSA
path runs cleanly with the fix rather than reproducing the race itself.

Tested-by: Mark Anthony Agarro <markanthonyagarro@gmail.com>

On Thu, Dec 24, 2026 09:35 PM, Gris Ge <cnfourt@gmail.com> wrote:
>
> `mt7921_csa_work()` reads `dev->new_ctx` under `dev->mt76.mutex`, but
> `mt7921_add_chanctx()` and `mt7921_remove_chanctx()` update the pointer
> without holding that mutex. The worker therefore races with a concurrent
> teardown: mac80211 frees the reserved channel context (calling
> `drv_remove_chanctx()`) before `drv_abort_channel_switch()` cancels the
> worker, so it can use a context that was just cleared and freed.
>
> `mt7921_channel_switch_rx_beacon()` is serialized with the writers by the
> wiphy mutex; the worker is not.
>
> Protect `dev->new_ctx` with `dev->mt76.mutex` in add_chanctx() and
> remove_chanctx(), and validate it under the lock in `mt7921_csa_work()`.
> Keep a local pointer so the context can neither become NULL nor be freed
> while it is being used.
>
> `mt76_connac_mcu_uni_set_chctx()` tolerates a NULL context by falling
> back to the current phy chandef, so this race does not always crash, but
> it can still dereference a freed context and silently program the wrong
> channel.
>
> Fixes: 8aa2f59260eb ("wifi: mt76: mt7921: introduce CSA support")
> Cc: stable@vger.kernel.org # 6.14+
> Signed-off-by: Gris Ge <cnfourt@gmail.com>
> ---
> Compile-tested only; I do not have MT7921 hardware to exercise the CSA path.
> Reference: https://lore.kernel.org/linux-wireless/20261025140123.12056-1-cnfourt@gmail.com/
>
>  drivers/net/wireless/mediatek/mt76/mt7921/main.c | 14 +++++++++++++-
>  1 file changed, 13 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/net/wireless/mediatek/mt76/mt7921/main.c b/drivers/net/wireless/mediatek/mt76/mt7921/main.c
> index 9b13e9c25cf3..6a575a2763f0 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt7921/main.c
> +++ b/drivers/net/wireless/mediatek/mt76/mt7921/main.c
> @@ -1394,7 +1394,10 @@ mt7921_add_chanctx(struct ieee80211_hw *hw,
>  {
>         struct mt792x_dev *dev = mt792x_hw_dev(hw);
>
> +       mutex_lock(&dev->mt76.mutex);
>         dev->new_ctx = ctx;
> +       mutex_unlock(&dev->mt76.mutex);
> +
>         return 0;
>  }
>
> @@ -1404,8 +1407,10 @@ mt7921_remove_chanctx(struct ieee80211_hw *hw,
>  {
>         struct mt792x_dev *dev = mt792x_hw_dev(hw);
>
> +       mutex_lock(&dev->mt76.mutex);
>         if (dev->new_ctx == ctx)
>                 dev->new_ctx = NULL;
> +       mutex_unlock(&dev->mt76.mutex);
>  }
>
>  static void
> @@ -1501,6 +1506,7 @@ static int mt7921_switch_vif_chanctx(struct ieee80211_hw *hw,
>
>  void mt7921_csa_work(struct work_struct *work)
>  {
> +       struct ieee80211_chanctx_conf *ctx;
>         struct mt792x_vif *mvif;
>         struct mt792x_dev *dev;
>         struct ieee80211_vif *vif;
> @@ -1512,8 +1518,14 @@ void mt7921_csa_work(struct work_struct *work)
>         vif = container_of((void *)mvif, struct ieee80211_vif, drv_priv);
>
>         mt792x_mutex_acquire(dev);
> +       ctx = dev->new_ctx;
> +       if (!ctx) {
> +               mt792x_mutex_release(dev);
> +               return;
> +       }
> +
>         ret = mt76_connac_mcu_uni_set_chctx(mvif->phy->mt76, &mvif->bss_conf.mt76,
> -                                           dev->new_ctx);
> +                                           ctx);
>         mt792x_mutex_release(dev);
>
>         ieee80211_chswitch_done(vif, !ret, 0);
> --
> 2.98.0
>

