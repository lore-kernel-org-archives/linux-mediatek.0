Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD969606A31A
	for <linux-mediatek@archiver.kernel.org>; Tue,  1 Dec 2026 16:36:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2uy/nEWk;
	dkim=pass (2048-bit key) header.d=mtu.edu header.i=@mtu.edu header.a=rsa-sha256 header.s=google header.b=MPskJEkx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=WqEwzTj/bAE5IwbTfbJLEibd0MIl8UYHl/Fk+mgC4vg=; b=2uy/nEWk2G0sp/
	JuGbZhWbRsTVz19x55vN4o2N1MWnZrcfjcGavhFfa+kmTcsrFYc4zN0TgEQHYW7Z7TPx/yGy5kiE1
	cfamQFISFwjYhR5lfDXRuQtEpIM/HwMu8j2UnNcYOy9R/WN1wB7RgxYUmavlXzZpbzDn9pCMd57kl
	di+DvBRxX2uFUDMDUB0z8tb09XJugwaBwfG41vgL3/eM8/aQHhYiBxMoSehtZDhk0wFwamtKHsZ65
	CAKDNHwxJt9Q4IjnOSfZQGmDVjbm4uTHNNMPIJollxisIXVwv1BuCP+LuBUyacUPNeU7dTk6Kl1+u
	mJ2os6qkOXbzX6oRg8oA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYQpt-00000008kgM-3CsP;
	Tue, 01 Dec 2026 16:36:12 +0000
Received: from mail-oo1-xc29.google.com ([2607:f8b0:4864:20::c29])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYQpq-00000008ker-0hKn
	for linux-mediatek@lists.infradead.org;
	Tue, 01 Dec 2026 16:36:08 +0000
Received: by mail-oo1-xc29.google.com with SMTP id 006d021491bc7-702fd86d674so7955643eaf.2
        for <linux-mediatek@lists.infradead.org>; Tue, 01 Dec 2026 08:36:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mtu.edu; s=google; t=1796142964; x=1796747764; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WqEwzTj/bAE5IwbTfbJLEibd0MIl8UYHl/Fk+mgC4vg=;
        b=MPskJEkxa9k33JIcLS7gjyANuOiiPDocbLPMBN3gWwMh+ziZ0dX+mJ/cZmK3OE2SWj
         o4ypN2vKO4H8cmXU6PcoIM91vI+LSXCmNcQIIiMgf6r8T/2YfaGaFnUkZ1QtVWZ7UTyx
         q0N01rXmZ6uOlkLr9ihkZ0Zuub2qqZQ+qWY5ujeSC4G8f3ZKZsKMQzEIHIkmS6inG6/1
         XMua63huHh2DmDiu6uG+OHyErWgb0eDkTCLVXw/5TC/oFWVjVJmx8EX9aYXwNapSrY6p
         Rxq1/UBR3dSHOb2ciOU3mr6hqRGUE74qqdH37IWRf64KBubYZ+ONb4Ny5ja+eEwH8Zye
         PeIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796142964; x=1796747764;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WqEwzTj/bAE5IwbTfbJLEibd0MIl8UYHl/Fk+mgC4vg=;
        b=00B/IIRpjTPxdmT7ZK5mqK1i6cp+Gvd7SdVeUYNG6rlBj8NMyqMD4bkbFhqsr/CReL
         O/kdmc1ee+FWfM5Vzt6ToI/Kb2rbvSAOS+qZzAirIy6XNa7MTNbZejnGk8YhYYvwVYIb
         6+zju7CCAi2PmPvqCNlY+Mh+fB/DHtLUlLkk6zI9LXjEXG0f1LE+TQo1Eqka/CbAbUUn
         ywDPGafm+7xHUNHqxuSj0+1vMtxPzOJqRVTMnTdywT+ZvzOcp41ds/ZH755yFFhnkwKg
         R8L4Spvp3OPJmSpqCuZQpieJd8o8GFVdM4CTXL2MOF9pfiXra/QlqdUOuGd2mEtgDfCG
         qlxQ==
X-Forwarded-Encrypted: i=1; AL+hErFr+j745gbi52/7z44r2VKMex1zECwYUM1MG9By+Aiqt/7kMfVem6+Q5nEYjfbH9ADda0+LvNu1EVbcxxA+Hw==@lists.infradead.org
X-Gm-Message-State: APuU4Z9Xjjwwq6eoupDd0A4sl813adZZIsb7mE2G40DdtoBEQFvFHLvg
	ouS1kiOTK8cJdhmKePe0VjlhfSAaZUS2fm0OQ2l4FlXQDQlhbE5Rf/6Ry7iTJNHuykC/YDhpBee
	25mOU6BOg
X-Gm-Gg: AZFdTZedWDSh3IKp0GoR0+JeSlVdlsuKXktF0R43Zk1ltIqfxmpQaR+19Y8fdGKKMhK
	W4+WcHt1EEJzu4TCxM3hdANHiXxgwzqQSZU2sMpyCgrBa6OKmAUEUK/Gh9IjICmjLzbClc/lHon
	jd+M9Q4A1TvorUZNdCOM69oPmj36/MEZYTz8JY7PlohNXi+amkoUsvR2PlIGfX8My3GE7YMq8Sj
	sL8fl5fPLwg+CKXJoklQCv/qt+nMT6OTABf+BVTQMTzatNsuTAlFohJS1wd3FndJE+fDAuEkEcn
	nbTdoSuGBC+rL7/GA+PbRhNjlaTwGaz/iyDaiKCMJcV6YMgrLELgwAL0qB6X675quB3GH8QOupq
	lnqalWKsID2nHn7DYd5/+bL31ljea5OEvuMqsZf4S0lgDkbklAGQq9qG1lu45wCqnLuRle2R/2c
	IwDiK98c22BrE8HqANlFe+IcpZrGKnZcLJvq7QZE34eJU9Yza/yTs5rKUkOHay9n/7Q2h55oqAs
	dzqvu/4e8TFBpOgeVrx9ZNr6Z6s27p2ZQTeqg0iEvIN4NijVNV7mVG+09L42YA0MXeJy5+VxoaF
	bdY0YTcaMItfrIyXgXFCcfD776w2ZPSye+CDb7q9RB+5G1vgPsjTkWmGriUFk7dqLMB2sGG+al8
	=
X-Received: by 2002:a05:6820:1c85:b0:71a:eeee:a49c with SMTP id 006d021491bc7-71b47e16d7dmr27947849eaf.88.1796142964439;
        Tue, 01 Dec 2026 08:36:04 -0800 (PST)
Received: from ?IPV6:2600:6c47:a200:6200:afa0:6442:e8ab:2fa2? ([2600:6c47:a200:6200:afa0:6442:e8ab:2fa2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc55895b9csm30098205fac.0.2026.12.01.08.36.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 08:36:03 -0800 (PST)
Message-ID: <af26206e-5d76-4063-8ebf-c826ccf853bd@mtu.edu>
Date: Tue, 1 Dec 2026 11:36:02 -0500
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] wifi: mt76: connac: honour injected HT/VHT rate and
 bandwidth
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>,
 Ryder Lee <ryder.lee@mediatek.com>
Cc: Shayne Chen <shayne.chen@mediatek.com>, Sean Wang
 <sean.wang@mediatek.com>, Devin <lucid_duck@justthetip.ca>,
 linux-wireless@vger.kernel.org, linux-mediatek@lists.infradead.org
References: <20261104142737.186484-1-albecken@mtu.edu>
Content-Language: en-US
From: Aaron Beckendorf <albecken@mtu.edu>
In-Reply-To: <20261104142737.186484-1-albecken@mtu.edu>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_083606_323458_A70C6E28 
X-CRM114-Status: GOOD (  23.37  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Devin,

Thanks for putting together this follow-up series on top of v2, and
thanks to both you and Martin for the thorough testing on MT7921AU and
MT7922.

The split across the four patches looks clean and addresses the
remaining radiotap injection gaps on connac2 without changing the normal
managed TX path. From my side, v2 needs no further changes and is ready
to serve as the base for this series in mt76-next.

Acked-by: Aaron Beckendorf albecken@mtu.edu

Thanks,
Aaron

On 11/4/26 09:26, Aaron Beckendorf wrote:
> On connac2 parts the fixed-rate TXD path uses the basic rate from
> mt76_connac2_mac_tx_rate_val() and ignores the rate carried in an
> injected frame's radiotap header, so monitor-mode injection always goes
> out at a legacy 20 MHz rate and cannot choose the modulation or channel
> width.
> 
> When info->control.rates[0] contains an HT or VHT MCS, set the TXD6 rate
> from it instead: mode (HT/VHT), MCS, NSS, and the channel width from the
> rate flags; for HT the whole MCS index is used, as mt7615 does. Legacy
> injection and the normal (non-fixed-rate) data path are unchanged.
> 
> This makes 20/40/80 MHz HT/VHT injection work on mt7921u. mt7925 and
> mt7996 build their own TX descriptor and are not affected.
> 
> Signed-off-by: Aaron Beckendorf <albecken@mtu.edu>
> ---
> v2:
>  - HT: use the whole MCS index in the rate index field; the v1 mask
>    (tr->idx & 0x7) dropped the second spatial stream, so HT MCS 8-15
>    went out as 0-7.  Caught in review by Devin <lucid_duck@justthetip.ca>.
>  - Also set the 160 MHz width; the shared mt76_connac2_mac_write_txwi()
>    is used by the 160-capable mt7915 family and mt7922, matching mt7615.
>  - Drop the mt7925u claim; mt7925 has its own mt7925_mac_write_txwi()
>    and never reaches this path.
> 
>  .../wireless/mediatek/mt76/mt76_connac_mac.c  | 37 +++++++++++++++++++
>  1 file changed, 37 insertions(+)
> 
> diff --git a/drivers/net/wireless/mediatek/mt76/mt76_connac_mac.c b/drivers/net/wireless/mediatek/mt76/mt76_connac_mac.c
> index 8481eac8d783..e62d39cb1ba5 100644
> --- a/drivers/net/wireless/mediatek/mt76/mt76_connac_mac.c
> +++ b/drivers/net/wireless/mediatek/mt76/mt76_connac_mac.c
> @@ -602,6 +602,43 @@ void mt76_connac2_mac_write_txwi(struct mt76_dev *dev, __le32 *txwi,
>  		u32 val = MT_TXD6_FIXED_BW;
>  		u8 spe_idx = mt76_connac_spe_idx(mphy->antenna_mask);
>  
> +		/* Honour an injected HT/VHT rate and bandwidth from radiotap:
> +		 * connac otherwise transmits at the basic rate picked by
> +		 * mt76_connac2_mac_tx_rate_val(), so monitor injection cannot
> +		 * select the modulation or channel width.
> +		 */
> +		if (info->control.rates[0].idx >= 0 &&
> +		    (info->control.rates[0].flags &
> +		     (IEEE80211_TX_RC_MCS | IEEE80211_TX_RC_VHT_MCS))) {
> +			struct ieee80211_tx_rate *tr = &info->control.rates[0];
> +			u8 mode, mcs, nss = 0, bw = 0;
> +
> +			if (tr->flags & IEEE80211_TX_RC_VHT_MCS) {
> +				mode = MT_PHY_TYPE_VHT;
> +				mcs = ieee80211_rate_get_vht_mcs(tr);
> +				nss = ieee80211_rate_get_vht_nss(tr) - 1;
> +			} else {
> +				mode = MT_PHY_TYPE_HT;
> +				/* the HT rate index encodes NSS in its upper
> +				 * bits, so pass it whole, as mt7615 does
> +				 */
> +				mcs = tr->idx;
> +				nss = tr->idx >> 3;
> +			}
> +
> +			if (tr->flags & IEEE80211_TX_RC_80_MHZ_WIDTH)
> +				bw = 2;
> +			else if (tr->flags & IEEE80211_TX_RC_40_MHZ_WIDTH)
> +				bw = 1;
> +			else if (tr->flags & IEEE80211_TX_RC_160_MHZ_WIDTH)
> +				bw = 3;
> +
> +			rate = FIELD_PREP(MT_TX_RATE_MODE, mode) |
> +			       FIELD_PREP(MT_TX_RATE_IDX, mcs) |
> +			       FIELD_PREP(MT_TX_RATE_NSS, nss);
> +			val = MT_TXD6_FIXED_BW | FIELD_PREP(MT_TXD6_BW, bw);
> +		}
> +
>  		/* hardware won't add HTC for mgmt/ctrl frame */
>  		txwi[2] |= cpu_to_le32(MT_TXD2_HTC_VLD);
>  
> 
> base-commit: 991a73f4909f1348ffb4b38765cdb522a775e4c2




